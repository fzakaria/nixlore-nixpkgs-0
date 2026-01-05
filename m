From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skia: 129-unstable-2024-09-18 -> 144-unstable-2025-12-02
Date: Mon, 05 Jan 2026 14:24:36 +0000
Message-ID: <477169.patch.6751c220a018@nixpkgs.nixlore.dev>
In-Reply-To: <477169@nixpkgs.nixlore.dev>
References: <477169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477169/commits/6751c220a0180a36af14da1819fc5c3f3ce08a89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7de1f10607e30625c88824dd94ee384f914607eb)
---
 pkgs/by-name/sk/skia/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 09c3c3851a62..d1395ac59e5e 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -30,19 +30,21 @@ stdenv.mkDerivation (finalAttrs: {
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
   # plus date of the tip of the corresponding chrome/m$version branch
-  version = "129-unstable-2024-09-18";
+  version = "144-unstable-2025-12-02";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
     # Tip of the chrome/m$version branch
-    rev = "dda581d538cb6532cda841444e7b4ceacde01ec9";
-    hash = "sha256-NZiZFsABebugszpYsBusVlTYnYda+xDIpT05cZ8Jals=";
+    rev = "ee20d565acb08dece4a32e3f209cdd41119015ca";
+    hash = "sha256-0LiFK/8873gei70iVhNGRlcFeGIp7tjDEfxTBz1LYv8=";
   };
 
   postPatch = ''
+    substituteInPlace BUILD.gn \
+      --replace-fail 'rebase_path("//bin/gn")' '"gn"'
     # System zlib detection bug workaround
     substituteInPlace BUILD.gn \
-      --replace-fail 'deps = [ "//third_party/zlib" ]' 'deps = []'
+      --replace-fail '"//third_party/zlib",' ""
   '';
 
   strictDeps = true;
