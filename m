From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Mon, 17 Aug 2026 09:59:14 +0000
Message-ID: <428871.rc3795413623@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3795413623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
>          [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
>        );
>      }
> -    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
> +    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld" && !stdenv.hostPlatform.isWindows) {

What I'm saying is, that if Windows' platform linker is `lld`, and it is Nixpkgs' provided `lld`, and it works without `NIX_LDFLAGS` set to `--undefined-version`, then it means maybe this is a dead code path that no one needs and can be removed entirely. I just checked, and taking `master` branch's `zlib` and applying:

```diff
diff --git i/pkgs/development/libraries/zlib/default.nix w/pkgs/development/libraries/zlib/default.nix
index d1ade7177909..c8713006221c 100644
--- i/pkgs/development/libraries/zlib/default.nix
+++ w/pkgs/development/libraries/zlib/default.nix
@@ -115,12 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
       NIX_CFLAGS_COMPILE = toString (
         [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
       );
-    }
-    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
-      # lld 16 enables --no-undefined-version by default
-      # This makes configure think it can't build dynamic libraries
-      # this may be removed when a version is packaged with https://github.com/madler/zlib/issues/960 fixed
-      NIX_LDFLAGS = "--undefined-version";
     };
 
   # We don't strip on static cross-compilation because of reports that native
```

Doesn't affect `nix build -Lf. zlib --argstr system aarch64-darwin` at all (it builds instantly, meaning Nixpkgs' darwin linker is not `lld`).

We need to verify this `--undefined-version` flag is still needed for at least one system, before we put more excluding conditions there like what you added.
