From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.data-password-entropy: modernize
Date: Sun, 26 Jul 2026 23:30:35 +0000
Message-ID: <546116.patch.c6a4c554a314@nixpkgs.nixlore.dev>
In-Reply-To: <546116@nixpkgs.nixlore.dev>
References: <546116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546116/commits/c6a4c554a314b33126048e786cd34e399cd63c4f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/data-password-entropy/default.nix      | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/data-password-entropy/default.nix b/pkgs/development/python-modules/data-password-entropy/default.nix
index afc7fd15c4c8..1cf30486671f 100644
--- a/pkgs/development/python-modules/data-password-entropy/default.nix
+++ b/pkgs/development/python-modules/data-password-entropy/default.nix
@@ -6,15 +6,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "data-password-entropy";
   version = "1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "alistratov";
     repo = "password-entropy-py";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-w721Y/zRMH3fsU0XtaGSDoj1GKqOW/IOGUfimoq4r2E=";
   };
 
@@ -36,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
-}
+})
