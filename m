From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bashlex: modernize
Date: Sat, 06 Jun 2026 08:09:18 +0000
Message-ID: <528701.patch.ad8b2eba9518@nixpkgs.nixlore.dev>
In-Reply-To: <528701@nixpkgs.nixlore.dev>
References: <528701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528701/commits/ad8b2eba951844e27b25b0fe5f6264fe10f2d442
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bashlex/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bashlex/default.nix b/pkgs/development/python-modules/bashlex/default.nix
index 7086beb3092e..9bbabfbc6e98 100644
--- a/pkgs/development/python-modules/bashlex/default.nix
+++ b/pkgs/development/python-modules/bashlex/default.nix
@@ -7,16 +7,18 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bashlex";
   version = "0.18";
 
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "idank";
     repo = "bashlex";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-ddZN91H95RiTLXx4lpES1Dmz7nNsSVUeuFuOEpJ7LQI=";
   };
 
@@ -37,4 +39,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/idank/bashlex";
     maintainers = with lib.maintainers; [ multun ];
   };
-}
+})
