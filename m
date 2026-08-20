From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jenkinsapi: fix version in pyproject.toml
Date: Thu, 20 Aug 2026 11:02:03 +0000
Message-ID: <554660.patch.cb275568da64@nixpkgs.nixlore.dev>
In-Reply-To: <554660@nixpkgs.nixlore.dev>
References: <554660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554660/commits/cb275568da6423525f2321331a142fc4d6e2f02b
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jenkinsapi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
index 2fd4d7167762..3dcced1242e3 100644
--- a/pkgs/development/python-modules/jenkinsapi/default.nix
+++ b/pkgs/development/python-modules/jenkinsapi/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatchling,
   mock,
+  pyprojectVersionPatchHook,
   pytest-mock,
   pytestCheckHook,
   pytz,
@@ -23,6 +24,10 @@ buildPythonPackage rec {
     hash = "sha256-1dTcT84cDpP9V4tVrgW2MTYx4jQj0/tZiAuakC+orUQ=";
   };
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     hatchling
   ];
