From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.asn1ate: convert to finalAttrs
Date: Wed, 03 Jun 2026 13:19:58 +0000
Message-ID: <527557.patch.8b46e75a1bbe@nixpkgs.nixlore.dev>
In-Reply-To: <527557@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557/commits/8b46e75a1bbe3cd0ae10fed3047dd031f371ef5d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1ate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index bd94be15529a..65e0fd4adcf6 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -6,14 +6,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "asn1ate";
   version = "0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     hash = "sha256-hdQJtgNGakuiQrEJwSqOy19R7EkEM6ceyE1jrx/ZEN0=";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     owner = "schneider-electric";
     repo = "asn1ate";
   };
@@ -31,4 +31,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
   };
-}
+})
