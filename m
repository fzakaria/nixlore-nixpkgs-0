From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Tue, 06 Oct 2026 15:05:58 +0000
Message-ID: <570813.r5430445365@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#pullrequestreview-5430445365
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I went back through my logs; it was the cross-compilation that caused me to drop this commit.

Putting `(lib.getDev curl)` in `nativeBuildInputs` means splicing resolves it to the *build* platform's curl when cross-compiling. `curl-config` is a shell script that hard-codes the `-L`/`-I` paths of the curl it ships with, so configure ends up handing Git's Makefile x86_64 library paths for an aarch64 build. The old `ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config` flag referenced the **host** curl, so it didn't have this problem.

Native builds are unaffected.

-----------

Claude-assisted repro instructions

----------

### Eval-only Repro (takes seconds)

From a checkout of this PR's head, run:
```sh
nix-instantiate --eval --strict --json -E '
  let
    pkgs = import ./. { };
    curlNames = drv: map (d: d.name)
      (builtins.filter (d: builtins.match ".*curl.*" (d.name or "") != null) drv.nativeBuildInputs);
  in {
    native          = curlNames pkgs.git;
    crossGit        = curlNames pkgs.pkgsCross.aarch64-multiplatform.git;
    crossGitMinimal = curlNames pkgs.pkgsCross.aarch64-multiplatform.gitMinimal;
  }' | jq .
```
Output:
```json
{
  "crossGit": [ "curl-8.22.0" ],
  "crossGitMinimal": [ "curl-aarch64-unknown-linux-gnu-8.22.0" ],
  "native": [ "curl-8.22.0" ]
}
```
- **`crossGit`:** `curl-8.22.0` is the x86_64 curl, so the cross build of `git` (and `gitFull`) gets the wrong one.
- **`crossGitMinimal`:** this is the host curl. `gitMinimal` passes `curl` explicitly via `.override`, which bypasses splicing. So the same line now behaves differently depending on the variant.

### Repro (full build)
```sh
nix-build -A pkgsCross.aarch64-multiplatform.git
nix-store -l "$(nix-instantiate -A pkgsCross.aarch64-multiplatform.git)" | grep -E 'CURL_LDFLAGS|skipping incompatible'
```
The log shows configure picking up the x86_64 curl, and the aarch64 linker rejecting it:
```
configure: Setting CURL_LDFLAGS to '-L/nix/store/<hash>-curl-8.22.0/lib -lcurl'
aarch64-unknown-linux-gnu-ld.bfd: skipping incompatible /nix/store/<hash>-curl-8.22.0/lib/libcurl.so
```
The `<hash>-curl-8.22.0` path is the build platform's curl.

The build still succeeds, but only by luck:
- **Linking:** the linker skips the incompatible library and finds the aarch64 libcurl through `NIX_LDFLAGS`.
- **Runtime paths:** `ld-wrapper` adds the x86_64 lib dir to the rpath, and `patchelf --shrink-rpath` removes it again in fixup because the machine type doesn't match.

### What to do

Pass the host `curl-config` to make instead of configure. Git's Makefile reads `CURL_CONFIG`, and a make variable on the command line takes priority over anything configure wrote. That works with and without a pre-generated `configure` script, which was the goal of this PR:
```diff
   nativeBuildInputs = [
     ...
     pkg-config
-    (lib.getDev curl)
   ]
...
   makeFlags = [
     "prefix=\${out}"
     "ZLIB_NG=1"
+    # curl-config is a shell script reporting the flags needed to link against curl.
+    "CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
   ]
```
These builds pass with that change on top of this PR:

- **Native, with the full install-check test suite:** `git`, `gitMinimal`, `gitFull` and `gitSVN`.
- **Cross, `pkgsCross.aarch64-multiplatform`:** `git` and `gitMinimal`. Their outputs reference only aarch64 store paths, and `git-remote-https` links the host libcurl.
