From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.trampoline: migrate to pyproject
Date: Fri, 31 Jul 2026 15:26:31 +0000
Message-ID: <547798.patch.8e69e77a8630@nixpkgs.nixlore.dev>
In-Reply-To: <547798@nixpkgs.nixlore.dev>
References: <547798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547798/commits/8e69e77a8630fac860004d30df9b6aec569e8791
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trampoline/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trampoline/default.nix b/pkgs/development/python-modules/trampoline/default.nix
index d6fa1a138eb9..08a3ebb68d0d 100644
--- a/pkgs/development/python-modules/trampoline/default.nix
+++ b/pkgs/development/python-modules/trampoline/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage {
   pname = "trampoline";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   # only wheel on pypi, no tags on git
   src = fetchFromGitLab {
@@ -18,6 +19,8 @@ buildPythonPackage {
     hash = "sha256-A/tuR+QW9sKh76Qjwn1uQxlVJgWrSFzXeBRDdnSi2o4=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "trampoline" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
