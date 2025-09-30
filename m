From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] bintools-wrapper: fix unsupported hardening on cygwin
Date: Tue, 30 Sep 2025 16:25:03 +0000
Message-ID: <447520.patch.ac2fdb5888b0@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/ac2fdb5888b04ca174e92c344ddd32a0f3c0836b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 984d5eb3a34d..3f87960fce50 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -377,11 +377,7 @@ stdenvNoCC.mkDerivation {
       fi
     ''
 
-    + optionalString hostPlatform.isCygwin ''
-      hardening_unsupported_flags+=" pic"
-    ''
-
-    + optionalString (targetPlatform.isAvr || targetPlatform.isWindows) ''
+    + optionalString (targetPlatform.isAvr || targetPlatform.isWindows || targetPlatform.isCygwin) ''
       hardening_unsupported_flags+=" relro bindnow"
     ''
 
