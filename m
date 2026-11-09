From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.17.0 -> 0.18.0
Date: Mon, 09 Nov 2026 14:00:37 +0000
Message-ID: <585349.c6741905325@nixpkgs.nixlore.dev>
In-Reply-To: <585349@nixpkgs.nixlore.dev>
References: <585349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585349#issuecomment-6741905325
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the link @Defelo

I was not able to leave a review on that PR, but there is a bug there.

It will break unless a new radicle-desktop version is released before it gets merged.
```
NIXPKGS_ALLOW_INSECURE=1 nix run github:Mic92/nix-update/4dbab2087a27dc063ffdde864c14cf574fb7f3e6 -- radicle-desktop; jj --no-pager diff --git pkgs/by-name/ra/radicle-desktop

$ nix-instantiate --eval --json --strict /nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /Users/nolith/src/nix/nixpkgs --argstr attribute '["radicle-desktop"]' --arg isFlake false --arg sanitizePositions true
Update 0.18.0 -> releases/httpd/0.31.0 in /Users/nolith/src/nix/nixpkgs/pkgs/by-name/ra/radicle-desktop/package.nix
$ nix-build --expr 'let src = (import "/Users/nolith/src/nix/nixpkgs" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/Users/nolith/src/nix/nixpkgs"))) then { config.checkMeta = false; overlays = []; } else { }))."radicle-desktop".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; })' --extra-experimental-features 'flakes nix-command'
Traceback (most recent call last):
  File "/nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/__init__.py", line 481, in main
    package = update(options)
  File "/nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/update.py", line 227, in update
    update_src_hash(opts, package.filename, package.hash)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/dependency_hashes.py", line 104, in update_hash_with_prefetch
    target_hash = nix_prefetch(opts, attr_name)
  File "/nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/dependency_hashes.py", line 93, in nix_prefetch
    raise UpdateError(msg)
nix_update.errors.UpdateError: failed to retrieve hash when trying to update radicle-desktop.src
--- nix stderr (last 20 lines) ---
       Output paths:
         /nix/store/6dmbw3ffyzrp29z5kdsrsid12rh203yc-z4V1sjrXqjvFdnCUbxPFqd5p4DtH5
       Last 15 log lines:
       > exporting https://oak.radicle.garden/z4V1sjrXqjvFdnCUbxPFqd5p4DtH5.git (rev refs/tags/releases/desktop/releases/httpd/0.31.0) into /nix/store/6dmbw3ffyzrp29z5kdsrsid12rh203yc-z4V1sjrXqjvFdnCUbxPFqd5p4DtH5
       > Initialized empty Git repository in /nix/store/6dmbw3ffyzrp29z5kdsrsid12rh203yc-z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/.git/
       > fatal: couldn't find remote ref refs/tags/releases/desktop/releases/httpd/0.31.0
       > warning: filtering not recognized by server, ignoring
       > remote: Enumerating objects: 1338, done.
       > remote: Counting objects: 100% (1338/1338), done.
       > remote: Compressing objects: 100% (1235/1235), done.
       > remote: Total 1338 (delta 112), reused 726 (delta 49), pack-reused 0 (from 0)
       > Receiving objects: 100% (1338/1338), 23.77 MiB | 22.58 MiB/s, done.
       > Resolving deltas: 100% (112/112), done.
       > From https://oak.radicle.garden/z4V1sjrXqjvFdnCUbxPFqd5p4DtH5
       >  * branch            HEAD       -> FETCH_HEAD
       > fatal: Not a valid object name
       > Unrecognized git object type:
       > Unable to checkout refs/tags/releases/desktop/releases/httpd/0.31.0 from https://oak.radicle.garden/z4V1sjrXqjvFdnCUbxPFqd5p4DtH5.git.
       For full logs, run:
         nix log /nix/store/fd86f37vd7y38yssm371z3qng7ksiqrf-z4V1sjrXqjvFdnCUbxPFqd5p4DtH5.drv
diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index f44b0e426b..304144058a 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {

 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.18.0";
+  version = "releases/httpd/0.31.0";

   __structuredAttrs = true;
```
As you can see it takes the `httpd` tag as a desktop update.

## suggested fix
```nix
passthru = {
  inherit (finalAttrs) env;
  updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "releases/desktop/(.*)"
    ];
  };
};
```
And a similar version for other project in the same repo.

This should correctly filter tags
```
NIXPKGS_ALLOW_INSECURE=1 nix run github:Mic92/nix-update/4dbab2087a27dc063ffdde864c14cf574fb7f3e6 -- --version-regex 'releases/desktop/(.*)' radicle-desktop; jj --no-pager diff --git pkgs/by-name/ra/radicle-desktop
$ nix-instantiate --eval --json --strict /nix/store/w2bpr12b8ga7h9vqqbj2flg821ik2ccj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /Users/nolith/src/nix/nixpkgs --argstr attribute '["radicle-desktop"]' --arg isFlake false --arg sanitizePositions true
$ git diff --color=never --word-diff=porcelain -- /Users/nolith/src/nix/nixpkgs/pkgs/by-name/ra/radicle-desktop/package.nix
Not updating version, already 0.18.0
Package maintainers:
  - faukah (@faukah)
  - Defelo (@Defelo)
  - Lorenz Leutgeb (@lorenzleutgeb)
  - Jörg Thalheim (@Mic92)
  - Julien Moutinho (@ju1m)
  - Matthias Beyer (@matthiasbeyer)
$ git -C /Users/nolith/src/nix/nixpkgs diff -- /Users/nolith/src/nix/nixpkgs/pkgs/by-name/ra/radicle-desktop
No changes detected, skipping remaining steps
```
