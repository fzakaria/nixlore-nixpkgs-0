From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcal: modernize
Date: Sun, 06 Sep 2026 01:53:50 +0000
Message-ID: <560388.patch.8dea5bc2c8a1@nixpkgs.nixlore.dev>
In-Reply-To: <560388@nixpkgs.nixlore.dev>
References: <560388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560388/commits/8dea5bc2c8a18afd601b19799b0bdd7d9687e71a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bc/bcal/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bc/bcal/package.nix b/pkgs/by-name/bc/bcal/package.nix
index 355faed38a07..4c4a84a7ac30 100644
--- a/pkgs/by-name/bc/bcal/package.nix
+++ b/pkgs/by-name/bc/bcal/package.nix
@@ -5,12 +5,16 @@
   readline,
   bc,
   python3Packages,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcal";
   version = "2.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "bcal";
@@ -29,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytestCheckHook
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   enabledTestPaths = [ "test.py" ];
 
   meta = {
