From: "Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix cargoLock issues
Date: Sat, 01 Nov 2025 11:01:37 +0000
Message-ID: <457517.patch.53a903da7a34@nixpkgs.nixlore.dev>
In-Reply-To: <457517@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517/commits/53a903da7a34e6be52932091e0aa358fbb9e4b05
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-apps/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
index 911e5d65c816..69d5fd0740c3 100644
--- a/pkgs/by-name/we/web-apps/package.nix
+++ b/pkgs/by-name/we/web-apps/package.nix
@@ -26,7 +26,10 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoLock = {
-    lockFile = "${src}/Cargo.lock";
+    lockFile = ./Cargo.lock;
+  };
+
+  cargoLock = {
     outputHashes = {
       "accesskit-0.16.0" = "sha256-uoLcd116WXQTu1ZTfJDEl9+3UPpGBN/QuJpkkGyRADQ=";
       "atomicwrites-0.4.2" = "sha256-QZSuGPrJXh+svMeFWqAXoqZQxLq/WfIiamqvjJNVhxA=";
