From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polarity: 0-unstable-2026-05-20 -> 0-unstable-2026-08-10, add version-regex
Date: Tue, 20 Oct 2026 03:48:29 +0000
Message-ID: <576222.patch.cf07ced85ed4@nixpkgs.nixlore.dev>
In-Reply-To: <576222@nixpkgs.nixlore.dev>
References: <576222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576222/commits/cf07ced85ed4623959179a56c6d0ab68f2a38f8d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polarity/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index 5537b7523aef..fa2cf2acba6d 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -7,18 +7,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polarity";
-  version = "0-unstable-2026-05-20";
+  version = "0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "polarity-lang";
     repo = "polarity";
-    rev = "522f7a7b70608cda6ce3207c81d26bef17b0cdf9";
-    hash = "sha256-o2+tOrWr8Rjy+r05PX9C6qtx70HDyhWlvza2Ssw15mk=";
+    rev = "2d8ad195effd61daa95e97aa3d1e172eefca5e9a";
+    hash = "sha256-EagBLOqLrTKwCR/yQ5docjq2VFD1u907haQqs9bPM6M=";
   };
 
   cargoHash = "sha256-7vBLZwUpZ/LQ4MO1JZhpErFvh5EQyS+7IN1U5wyAP/E=";
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(\\d.*)"
+    ];
+  };
 
   meta = {
     description = "Language with Dependent Data and Codata Types";
