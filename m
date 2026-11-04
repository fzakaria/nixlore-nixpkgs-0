From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rubberband: use fetchFromSourcehut
Date: Wed, 04 Nov 2026 09:25:27 +0000
Message-ID: <583118.patch.5d7b0a949930@nixpkgs.nixlore.dev>
In-Reply-To: <583118@nixpkgs.nixlore.dev>
References: <583118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583118/commits/5d7b0a9499308198194802238f3a4f6618e0f89b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index eaae08daf40c..53a18a59ccfe 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromSourcehut,
   pkg-config,
   libsamplerate,
   libsndfile,
@@ -18,9 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rubberband";
   version = "4.0.0";
 
-  src = fetchurl {
-    url = "https://breakfastquay.com/files/releases/rubberband-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-rwUDE+5jvBizWy4GTl3OBbJ2qvbRqiuKgs7R/i+AKOk=";
+  src = fetchFromSourcehut {
+    vc = "hg";
+    owner = "~breakfastquay";
+    repo = "rubberband";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TjW+Op750ZzPVD3c/ybyYGM0G65nK5JgMBr/MMsQ8kw=";
   };
 
   patches = [
