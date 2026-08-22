From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_json-tui:_1.4.1_=E2=86=92_1.4.2?=
Date: Sat, 22 Aug 2026 08:40:27 +0000
Message-ID: <555330.patch.704d99515e28@nixpkgs.nixlore.dev>
In-Reply-To: <555330@nixpkgs.nixlore.dev>
References: <555330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555330/commits/704d99515e28764a2a28c5b3bcbe86139ef8adcc
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-tui/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/js/json-tui/package.nix b/pkgs/by-name/js/json-tui/package.nix
index 05cc08c6f76c..6a1163d0ddf4 100644
--- a/pkgs/by-name/js/json-tui/package.nix
+++ b/pkgs/by-name/js/json-tui/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch2,
   fetchFromGitHub,
 
   cmake,
@@ -16,23 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "json-tui";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "ArthurSonzogni";
     repo = "json-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qS2EbCxH8sUUJMu5hwm1+Nu6SsJRfLReX56YSd1RZU4=";
+    hash = "sha256-PXiTlTwF/qL/Nq1PSf8PHgKa0MD6QrA0tSWiFfm93Gk=";
   };
 
-  patches = [
-    # fixes tests - https://github.com/ArthurSonzogni/json-tui/pull/37
-    (fetchpatch2 {
-      url = "https://github.com/ArthurSonzogni/json-tui/commit/645060a016c1e1ca84b9e1dc638a926415aaa5fe.patch?full_index=1";
-      hash = "sha256-8AZEZgU8HHyaasb/7LegSwRAMo1iyonv3XUY284nYKg=";
-    })
-  ];
-
   strictDeps = true;
 
   buildInputs = [
