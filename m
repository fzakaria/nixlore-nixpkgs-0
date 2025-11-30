From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] processing: pin version of processing-website and processing-example repos
Date: Sun, 30 Nov 2025 16:22:32 +0000
Message-ID: <466611.patch.b0cf9126f3d0@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611/commits/b0cf9126f3d0ba6f88b9ced1b1f6bfc970747101
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/processing/deps.json   | 8 ++++----
 pkgs/by-name/pr/processing/package.nix | 6 ++++++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/processing/deps.json b/pkgs/by-name/pr/processing/deps.json
index 4253f5e0093a..d42591ac99b5 100644
--- a/pkgs/by-name/pr/processing/deps.json
+++ b/pkgs/by-name/pr/processing/deps.json
@@ -54,11 +54,11 @@
   }
  },
  "https://github.com/processing": {
-  "processing-examples/archive/refs/heads/main": {
-   "zip": "sha256-wdEtav8l32+dvZfbekLAHFSQs80Zb10Ze3+cU5IBEQM="
+  "processing-examples/archive/b10c9e9a05a0d6c20d233ca7f30d315b5047720e": {
+   "zip": "sha256-08ADdtsZ/lkbERbHliM5SSaFcTUnOplJdQx7eYR43qU="
   },
-  "processing-website/archive/refs/heads/main": {
-   "zip": "sha256-Jn9PVtyrNOvFEaft6igDGu1aFw3zjn4aCHsLf6FBVG8="
+  "processing-website/archive/f11676d1b7464291a23ae834f2ef6ab00baaed8e": {
+   "zip": "sha256-MC3Ce5B5bFUA0aCkFQPCMGA5QuUw5vjmSzFnyEfR3Nw="
   }
  },
  "https://jogamp.org/deployment/maven/org/jogamp": {
diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 01d8be918e92..086a7b1db3d2 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -125,6 +125,12 @@ stdenv.mkDerivation rec {
 
   dontWrapGApps = true;
 
+  postPatch = ''
+    substituteInPlace app/build.gradle.kts \
+      --replace-fail "https://github.com/processing/processing-examples/archive/refs/heads/main.zip" "https://github.com/processing/processing-examples/archive/b10c9e9a05a0d6c20d233ca7f30d315b5047720e.zip" \
+      --replace-fail "https://github.com/processing/processing-website/archive/refs/heads/main.zip" "https://github.com/processing/processing-website/archive/f11676d1b7464291a23ae834f2ef6ab00baaed8e.zip"
+  '';
+
   buildPhase = ''
     runHook preBuild
 
