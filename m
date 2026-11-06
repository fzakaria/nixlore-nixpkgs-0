From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.symbolic: fix build by adding system libs
Date: Fri, 06 Nov 2026 18:06:00 +0000
Message-ID: <584111.patch.5212f2b3b30d@nixpkgs.nixlore.dev>
In-Reply-To: <584111@nixpkgs.nixlore.dev>
References: <584111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584111/commits/5212f2b3b30d2abe32c996ec458b62c0834ccc9e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Top-level `zstd` and python `zstd` have a name conflict, so
we must inherit from the top level package set.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/symbolic/default.nix | 7 +++++++
 pkgs/top-level/python-packages.nix                   | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/symbolic/default.nix b/pkgs/development/python-modules/symbolic/default.nix
index 0e8a906d4d99..2717dd6eed79 100644
--- a/pkgs/development/python-modules/symbolic/default.nix
+++ b/pkgs/development/python-modules/symbolic/default.nix
@@ -7,6 +7,8 @@
   rustc,
   cargo,
   milksnake,
+  pkg-config,
+  zstd,
   cffi,
   pytestCheckHook,
   nix-update-script,
@@ -37,6 +39,11 @@ buildPythonPackage (finalAttrs: {
     rustc
     cargo
     milksnake
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
   ];
 
   dependencies = [ cffi ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ffd028f5d7d..c3850116a146 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20532,7 +20532,7 @@ self: super: with self; {
 
   symbex = callPackage ../development/python-modules/symbex { };
 
-  symbolic = callPackage ../development/python-modules/symbolic { };
+  symbolic = callPackage ../development/python-modules/symbolic { inherit (pkgs) zstd; };
 
   symengine = callPackage ../development/python-modules/symengine { inherit (pkgs) symengine; };
 
