From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback-x11: init at 0-unstable-2025-07-20
Date: Sun, 20 Jul 2025 13:08:12 +0000
Message-ID: <426859.rc2217803095@nixpkgs.nixlore.dev>
In-Reply-To: <426859.patch.715e0a9468f2@nixpkgs.nixlore.dev>
References: <426859@nixpkgs.nixlore.dev> <426859.patch.715e0a9468f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426859#discussion_r2217803095
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayback-x11/package.nix b/pkgs/by-name/wa/wayback-x11/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libxkbcommon
> +    pixman
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

FYI I was able to build `pkgsCross.aarch64-multiplatform.wayback-x11` with:

Click to view diff
```diff
diff --git a/pkgs/by-name/wa/wayback-x11/package.nix b/pkgs/by-name/wa/wayback-x11/package.nix
index 0d5236cac118..2c3423f0a952 100644
--- a/pkgs/by-name/wa/wayback-x11/package.nix
+++ b/pkgs/by-name/wa/wayback-x11/package.nix
@@ -28,11 +28,18 @@ stdenv.mkDerivation {
     hash = "sha256-+4fPMVVPoUAYbt0jgfl+dmt0ZNyGGWF7xuF1UzZ2uiU=";
   };
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     scdoc
+    wayland-scanner
   ];
 
   buildInputs = [
@@ -40,7 +47,6 @@ stdenv.mkDerivation {
     pixman
     wayland
     wayland-protocols
-    wayland-scanner
     wlroots_0_19
     xwayland
   ];
```
