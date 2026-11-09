From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 03:52:11 +0000
Message-ID: <585253.patch.dfb741196273@nixpkgs.nixlore.dev>
In-Reply-To: <585253@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253/commits/dfb741196273976401894739a7baf723d5c53c10
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pk/pkgConfigCheckHook/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
index bcc702baf8f5..a4e9d47f5d13 100644
--- a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
@@ -2,17 +2,20 @@
   lib,
   callPackage,
   makeSetupHook,
-  buildPackages,
+  pkg-config,
   lunasvg,
 }:
 
 makeSetupHook {
   name = "pkg-config-check-hook";
 
-  propagatedNativeBuildInputs = [ buildPackages.pkg-config ];
+  # setupHooks go in nativeBuildInputs (or nativeInstallCheckInputs), so their
+  # propagatedBuildInputs go into the consumers' nativeBuildInputs
+  # see makeSetupHook docs
+  propagatedBuildInputs = [ pkg-config ];
 
   substitutions = {
-    pkgconfig = lib.getExe buildPackages.pkg-config;
+    pkgconfig = lib.getExe pkg-config;
   };
 
   passthru = {
