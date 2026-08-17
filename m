From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "xorg-server: re-enable strictflexarrays1 on darwin"
Date: Mon, 17 Aug 2026 16:29:50 +0000
Message-ID: <553671.patch.b4b2820068f7@nixpkgs.nixlore.dev>
In-Reply-To: <553671@nixpkgs.nixlore.dev>
References: <553671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553671/commits/b4b2820068f7c311bbca3303f553b0add95d2a49
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-server/package.nix | 3 +++
 pkgs/by-name/xt/xtrans/package.nix      | 9 ---------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 3cfd2b124c1a..63d1bd16f1bd 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -176,6 +176,9 @@ stdenv.mkDerivation (finalAttrs: {
       --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
   '';
 
+  # avoid linux rebuilds
+  ${if stdenv.hostPlatform.isDarwin then "hardeningDisable" else null} = [ "strictflexarrays1" ];
+
   # default X install symlinks this to Xorg, we want XQuartz
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     ln -sf $out/bin/Xquartz $out/bin/X
diff --git a/pkgs/by-name/xt/xtrans/package.nix b/pkgs/by-name/xt/xtrans/package.nix
index 5f6a4b9b7eaa..f5b69cdf854d 100644
--- a/pkgs/by-name/xt/xtrans/package.nix
+++ b/pkgs/by-name/xt/xtrans/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   writeScript,
   testers,
@@ -16,14 +15,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+q/qFmvyRRoXPZ1ZM1KUDsZAQUXF0dpcITQjzk01npI=";
   };
 
-  patches = [
-    # fix darwin crashes with fortify when using launchctl socket activation
-    (fetchpatch {
-      url = "https://gitlab.freedesktop.org/xorg/lib/libxtrans/-/commit/79f6b0bfe2170496e8c37626043d009f4cd3f1e1.patch";
-      hash = "sha256-Y8QY1yAiOI/rSNi71/Qhsn6UEql556/pS2av7+vmGQA=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [ pkg-config ];
