From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages.beta: fix eval
Date: Tue, 22 Jul 2025 06:28:20 +0000
Message-ID: <427366.patch.29028ebf525b@nixpkgs.nixlore.dev>
In-Reply-To: <427366@nixpkgs.nixlore.dev>
References: <427366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427366/commits/29028ebf525b797ef142f14d4be55e22acf20449
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attribute shouldn't be available when no beta versions are
packaged, otherwise it fails eval in CI.

(cherry picked from commit a6910dc450078d9e0614c0347a7340139131a74d)
---
 pkgs/development/compilers/flutter/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index a9ce1c6939aa..192b6e61fd06 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -129,7 +129,11 @@ let
 in
 flutterVersions
 // {
+  inherit wrapFlutter mkFlutter;
+}
+// lib.optionalAttrs (betaFlutterVersions != { }) {
   beta = flutterVersions.${lib.last (lib.naturalSort (builtins.attrNames betaFlutterVersions))};
+}
+// lib.optionalAttrs (stableFlutterVersions != { }) {
   stable = flutterVersions.${lib.last (lib.naturalSort (builtins.attrNames stableFlutterVersions))};
-  inherit wrapFlutter mkFlutter;
 }
