From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tinyrecord: modernize
Date: Fri, 31 Jul 2026 14:20:56 +0000
Message-ID: <547778.patch.d74c85afc565@nixpkgs.nixlore.dev>
In-Reply-To: <547778@nixpkgs.nixlore.dev>
References: <547778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547778/commits/d74c85afc565e0c996dc316f0a6bd8c81ede58d2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyrecord/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tinyrecord/default.nix b/pkgs/development/python-modules/tinyrecord/default.nix
index 1d7bd3bd46cf..08aae6f9ce13 100644
--- a/pkgs/development/python-modules/tinyrecord/default.nix
+++ b/pkgs/development/python-modules/tinyrecord/default.nix
@@ -7,15 +7,17 @@
   tinydb,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tinyrecord";
   version = "0.2.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "eugene-eeo";
     repo = "tinyrecord";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mF4hpHuNyiQ5DurRnyLck5e/Vp26GCLkhD8eeSB4NYs=";
   };
 
@@ -33,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Transaction support for TinyDB";
     homepage = "https://github.com/eugene-eeo/tinyrecord";
-    changelog = "https://github.com/eugene-eeo/tinyrecord/releases/tag/v${version}";
+    changelog = "https://github.com/eugene-eeo/tinyrecord/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
