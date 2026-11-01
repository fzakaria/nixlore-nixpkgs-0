From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 01 Nov 2026 02:49:09 +0000
Message-ID: <581545.rc4434175060@nixpkgs.nixlore.dev>
In-Reply-To: <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev> <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#discussion_r4434175060
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -28,26 +62,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  '';
> +
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
> -    (lib.cmakeBool "DISABLE_GO" true)
> -    (lib.cmakeBool "DISABLE_PERL" true)
>      (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
> +    (lib.cmakeBool "ENABLE_DIST_PKG" true)

[blocker] this is a problem. cherry-picking these commits to master (for cached deps), and then building on aarch64-darwin:
```
CMake Error at CMakeLists.txt:97 (message):
  ENABLE_DIST_PKG is not supported on macOS or Windows and will be ignored.
```
after staring at their cmake for a while, i *believe* the easiest fix is just something like
```nix
  # it seems that ENABLE_DIST_PKG rejects apple because of symbol versioning,
  # but we disable symbol versioning ourselves.
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "if(NOT UNIX OR APPLE)" "if(NOT UNIX)"
  '';
```
this is because the only sub-knob that `ENABLE_DIST_PKG` properly exposes is `ENABLE_SYMBOL_VERSIONING`, and the rest are implicit and set in a way that's hard to override. we already disable `ENABLE_SYMBOL_VERSIONING`, so i thiiiink it's okay to just ignore this check. this seems to be the smallest patch that does what we need, but feel free to go with something that has similar effect.
