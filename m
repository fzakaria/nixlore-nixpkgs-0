From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Fri, 30 Jan 2026 19:31:05 +0000
Message-ID: <483412.rc2747670279@nixpkgs.nixlore.dev>
In-Reply-To: <483412.rc2747394417@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.rc2747394417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2747670279
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> +  installPhase = ''
> +    make install-man MANDIR=$man/share/man
> +    make install-bin PREFIX=$out
> +    mkdir -p $out/etc/default
> +    cp earlyoom.default $out/etc/default/earlyoom
> +    mkdir -p $out/lib/systemd/system
> +    cp earlyoom.service $out/lib/systemd/system/
> +  '';

When removing the custom install phase so it uses the default, it fails because it's trying to install some files into `/etc` instead of `$out/etc` after https://github.com/rfjakob/earlyoom/pull/329.

I think the best solution is to revert it by overriding `makeFlags`:
```diff
diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
index 1b27b2d98287..ada854ec70e5 100644
--- a/pkgs/by-name/ea/earlyoom/package.nix
+++ b/pkgs/by-name/ea/earlyoom/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "VERSION=${finalAttrs.version}"
     "PREFIX=${placeholder "out"}"
+    "SYSCONFDIR=${placeholder "out"}/etc"
+    "SYSTEMDUNITDIR=${placeholder "out"}/etc/systemd/system"
   ]
   ++ lib.optional withManpage "MANDIR=${placeholder "man"}/share/man";
 
```
