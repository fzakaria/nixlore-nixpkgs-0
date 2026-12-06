From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/53] xhosts: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:42 +0000
Message-ID: <598188.patch.10d48ed57e3d@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/10d48ed57e3dce83ed7dce32d5fdc55cebf816dc
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xhosts/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xh/xhosts/package.nix b/pkgs/by-name/xh/xhosts/package.nix
index 3a2ddd582d37..557ba66ecde2 100644
--- a/pkgs/by-name/xh/xhosts/package.nix
+++ b/pkgs/by-name/xh/xhosts/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
@@ -25,6 +26,13 @@ rustPlatform.buildRustPackage {
 
   postFixup = "mv $out/lib/*.so $out/lib/libnss_xhosts.so.2";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--generate-lockfile"
+    ];
+  };
+
   meta = {
     description = "NSS Module which supports wildcards";
     homepage = "https://github.com/dvob/nss-xhosts";
