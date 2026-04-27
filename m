From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Mon, 27 Apr 2026 14:28:24 +0000
Message-ID: <474696.rc3148022534@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc3143609484@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc3143609484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3148022534
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +      cd "$out"
> +
> +      git rev-parse --short=8 HEAD > $out/COMMIT
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
> +
> +      pushd externals
> +      git submodule update --init --recursive \
> +        sdl3 \

What error are you getting? It builds fine for me with these changes:

```diff
diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
index c6a2bf60dc6b..ce96db1c621e 100644
--- a/pkgs/by-name/sh/shadps4-qt/package.nix
+++ b/pkgs/by-name/sh/shadps4-qt/package.nix
@@ -8,6 +8,7 @@
   qt6,
 
   fmt,
+  sdl3,
   toml11,
 
   shadps4,
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D+1X51S3q8ZrjNN66w+MEO5C79VmXmlwbrd72GMh1Ag=";
+    hash = "sha256-lRZH9fokUKN/n3m/ZkTsRHwkwZZ04buvqBMXYLrqqLE=";
 
     postCheckout = ''
       cd "$out"
@@ -29,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
       date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
 
       git -C externals submodule update --init --recursive \
-        sdl3 \
         volk \
         json
     '';
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fmt
+    sdl3
     toml11
     qt6.qtbase
     qt6.qttools
```
