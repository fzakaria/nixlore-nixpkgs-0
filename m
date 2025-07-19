From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages.beta: fix eval
Date: Sat, 19 Jul 2025 11:09:04 +0000
Message-ID: <426641.patch.a6910dc45007@nixpkgs.nixlore.dev>
In-Reply-To: <426641@nixpkgs.nixlore.dev>
References: <426641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426641/commits/a6910dc450078d9e0614c0347a7340139131a74d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attribute shouldn't be available when no beta versions are
packaged, otherwise it fails eval in CI.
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
