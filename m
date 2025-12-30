From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.feedparser: clean up
Date: Tue, 30 Dec 2025 00:28:28 +0000
Message-ID: <475185.patch.3ca354a905b3@nixpkgs.nixlore.dev>
In-Reply-To: <475185@nixpkgs.nixlore.dev>
References: <475185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475185/commits/3ca354a905b39552bceac7596ac2d002164b1bed
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/feedparser/default.nix     | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 3c0b6e075146..63b58214b3b4 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   python,
   setuptools,
   sgmllib3k,
@@ -12,22 +12,28 @@ buildPythonPackage rec {
   version = "6.0.12";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZPds6Qrj6O9dHt4PjTtQzia8znHdiuXoKxzS1KX5Qig=";
-  };
+  __darwinAllowLocalNetworking = true;
 
-  nativeBuildInputs = [ setuptools ];
+  src = fetchFromGitHub {
+    owner = "kurtmckee";
+    repo = "feedparser";
+    tag = "v${version}";
+    hash = "sha256-ZLn4Naf0CQG04iXfVJVimrBQ7TGBEPcEPCF3XMjX/Mo=";
+  };
 
-  propagatedBuildInputs = [ sgmllib3k ];
+  build-system = [ setuptools ];
 
-  __darwinAllowLocalNetworking = true;
+  dependencies = [ sgmllib3k ];
 
   checkPhase = ''
+    runHook preCheck
+
     # Tests are failing
     # AssertionError: unexpected '~' char in declaration
     rm tests/wellformed/sanitize/xml_declaration_unexpected_character.xml
     ${python.interpreter} -Wd tests/runtests.py
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "feedparser" ];
