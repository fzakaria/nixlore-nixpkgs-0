From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.rigour: 0.8.2 -> 1.2.2
Date: Wed, 06 Aug 2025 18:38:55 +0000
Message-ID: <431534.patch.b4e057c12554@nixpkgs.nixlore.dev>
In-Reply-To: <431534@nixpkgs.nixlore.dev>
References: <431534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431534/commits/b4e057c1255448fdfd105f8ae433a316c4c2ad9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rigour/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rigour/default.nix b/pkgs/development/python-modules/rigour/default.nix
index 0d11ffb20d47..9d88f21c99db 100644
--- a/pkgs/development/python-modules/rigour/default.nix
+++ b/pkgs/development/python-modules/rigour/default.nix
@@ -1,32 +1,34 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
+  ahocorasick-rs,
   babel,
   banal,
+  buildPythonPackage,
+  fetchFromGitHub,
   fingerprints,
+  hatchling,
   jellyfish,
   jinja2,
   normality,
+  orjson,
+  pytestCheckHook,
   python-stdnum,
   pytz,
   pyyaml,
   rapidfuzz,
   typing-extensions,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "rigour";
-  version = "0.8.2";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opensanctions";
     repo = "rigour";
     tag = "v${version}";
-    hash = "sha256-endggriOj+DBWfcYDQ034OvzxVCaHV9QUMAk0qtSYPg=";
+    hash = "sha256-k0rOl9mkSD7Evb8wc043Coa2UNSlaX7BqUscqcEciRQ=";
   };
 
   build-system = [
@@ -34,12 +36,14 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    ahocorasick-rs
     babel
     banal
     fingerprints
     jellyfish
     jinja2
     normality
+    orjson
     python-stdnum
     pytz
     pyyaml
