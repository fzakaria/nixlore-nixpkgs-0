From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skia: 129-unstable-2024-09-18 -> chrome-m139-unstable-2025-09-16
Date: Tue, 30 Sep 2025 21:03:15 +0000
Message-ID: <447581.patch.116a2927f933@nixpkgs.nixlore.dev>
In-Reply-To: <447581@nixpkgs.nixlore.dev>
References: <447581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447581/commits/116a2927f933cdcfb69b392b40ba2d4a6e461bde
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 09c3c3851a62..e647e4f28f28 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -30,19 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
   # plus date of the tip of the corresponding chrome/m$version branch
-  version = "129-unstable-2024-09-18";
+  version = "chrome-m139-unstable-2025-09-16";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
     # Tip of the chrome/m$version branch
-    rev = "dda581d538cb6532cda841444e7b4ceacde01ec9";
-    hash = "sha256-NZiZFsABebugszpYsBusVlTYnYda+xDIpT05cZ8Jals=";
+    rev = "6e91d188c3b9e17cb558e847a8e98588693d20a7";
+    hash = "sha256-imZf95oh5+ucL6m7m6PXj9HrZBq+VE9Gw8cScxqqa4g=";
   };
 
   postPatch = ''
     # System zlib detection bug workaround
     substituteInPlace BUILD.gn \
-      --replace-fail 'deps = [ "//third_party/zlib" ]' 'deps = []'
+      --replace-fail "\"//third_party/zlib\"," ""
   '';
 
   strictDeps = true;
