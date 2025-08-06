From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.normality: 2.6.1 -> 3.0.1
Date: Wed, 06 Aug 2025 18:38:52 +0000
Message-ID: <431534.patch.3cbc97be2c5b@nixpkgs.nixlore.dev>
In-Reply-To: <431534@nixpkgs.nixlore.dev>
References: <431534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431534/commits/3cbc97be2c5b4a9c15af527fd1dc6938af63fb13
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pudo/normality/compare/2.6.1...3.0.1
---
 .../python-modules/normality/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/normality/default.nix b/pkgs/development/python-modules/normality/default.nix
index 3e46d2cdf2bf..242a8295c622 100644
--- a/pkgs/development/python-modules/normality/default.nix
+++ b/pkgs/development/python-modules/normality/default.nix
@@ -3,36 +3,36 @@
   fetchFromGitHub,
   buildPythonPackage,
   hatchling,
-  text-unidecode,
   charset-normalizer,
   chardet,
   banal,
   pyicu,
   pytestCheckHook,
 }:
+
 buildPythonPackage rec {
   pname = "normality";
-  version = "2.6.1";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pudo";
     repo = "normality";
-    rev = version;
-    hash = "sha256-RsZP/GkEuPKGZK2+/57kvMwm9vk0FTKN2/XtOmfoZxA=";
+    tag = version;
+    hash = "sha256-AAxFsdh2pv317hn9vr8Xpz9QPLYEa3KMDcObwR51NWo=";
   };
 
-  buildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     charset-normalizer
-    text-unidecode
     chardet
     banal
     pyicu
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "normality" ];
 
   meta = {
