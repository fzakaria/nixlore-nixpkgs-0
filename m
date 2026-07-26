From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: modernize
Date: Sun, 26 Jul 2026 20:20:54 +0000
Message-ID: <546054.patch.862cf2c919fb@nixpkgs.nixlore.dev>
In-Reply-To: <546054@nixpkgs.nixlore.dev>
References: <546054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546054/commits/862cf2c919fb4597914cafbe15265defb8857852
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/qd/qdl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index bea86693c187..84d97af3948b 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -10,6 +10,7 @@
   libzip,
   cmocka,
   ninja,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -17,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
   version = "2.7.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
@@ -56,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
