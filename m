From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beanstalkc: modernize
Date: Sat, 06 Jun 2026 08:42:51 +0000
Message-ID: <528717.patch.042f9503512b@nixpkgs.nixlore.dev>
In-Reply-To: <528717@nixpkgs.nixlore.dev>
References: <528717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528717/commits/042f9503512b9c917183bd8e56095850e27084cb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanstalkc/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/beanstalkc/default.nix b/pkgs/development/python-modules/beanstalkc/default.nix
index dff8532193cb..9c68c45cbb28 100644
--- a/pkgs/development/python-modules/beanstalkc/default.nix
+++ b/pkgs/development/python-modules/beanstalkc/default.nix
@@ -5,26 +5,30 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "beanstalkc";
   version = "0.5.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "bosondata";
     repo = "beanstalkc";
-    rev = "v${version}";
-    sha256 = "1dpb1yimp2pfnikmgsb2fr9x6h8riixlsx3xfqphnfvrid49vw5s";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uvCdSIt5Owsvdn10TXuMGUHTU3Zi6VdntO6KW6MP67Y=";
   };
 
   build-system = [ setuptools ];
 
   doCheck = false;
 
+  pythonImportsCheck = [ "beanstalkc" ];
+
   meta = {
     description = "Simple beanstalkd client library for Python";
     maintainers = with lib.maintainers; [ aanderse ];
     license = lib.licenses.asl20;
     homepage = "https://github.com/earl/beanstalkc";
   };
-}
+})
