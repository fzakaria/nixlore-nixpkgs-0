From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiokef: fix build, disable on 3.14
Date: Wed, 11 Feb 2026 04:40:47 +0000
Message-ID: <489315.patch.ae40e0fe5305@nixpkgs.nixlore.dev>
In-Reply-To: <489315@nixpkgs.nixlore.dev>
References: <489315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489315/commits/ae40e0fe5305c6389987741282dff19052f12eed
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiokef/default.nix            | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiokef/default.nix b/pkgs/development/python-modules/aiokef/default.nix
index a6c5f4cba9b0..899aa73c90dd 100644
--- a/pkgs/development/python-modules/aiokef/default.nix
+++ b/pkgs/development/python-modules/aiokef/default.nix
@@ -5,27 +5,35 @@
   fetchFromGitHub,
   pytestCheckHook,
   pytest-cov-stub,
+  pythonAtLeast,
   tenacity,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aiokef";
   version = "0.2.17";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "basnijholt";
     repo = "aiokef";
-    rev = "v${version}";
-    sha256 = "0ms0dwrpj80w55svcppbnp7vyl5ipnjfp1c436k5c7pph4q5pxk9";
+    tag = "v${version}";
+    hash = "sha256-afZbMIH3HlamGYSF66S9sVC/z7XrXrZ1KRwgeTNvQFc=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   postPatch = ''
     substituteInPlace tox.ini \
       --replace "--mypy" ""
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     async-timeout
     tenacity
   ];
