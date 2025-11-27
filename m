From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python313Packages.dissect-target: 3.23.1 -> 3.24
Date: Thu, 27 Nov 2025 19:02:37 +0000
Message-ID: <465706.patch.e8f3144427f0@nixpkgs.nixlore.dev>
In-Reply-To: <465706@nixpkgs.nixlore.dev>
References: <465706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465706/commits/e8f3144427f035b93ffc119b8549985ad907bc87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/dissect.target/releases/tag/3.24
---
 .../python-modules/dissect-target/default.nix      | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-target/default.nix b/pkgs/development/python-modules/dissect-target/default.nix
index dca42e401eed..4c3f4bed3c4d 100644
--- a/pkgs/development/python-modules/dissect-target/default.nix
+++ b/pkgs/development/python-modules/dissect-target/default.nix
@@ -8,6 +8,7 @@
   dissect-cim,
   dissect-clfs,
   dissect-cstruct,
+  dissect-database,
   dissect-esedb,
   dissect-etl,
   dissect-eventlog,
@@ -33,28 +34,24 @@
   paho-mqtt,
   pycryptodome,
   pytestCheckHook,
-  pythonOlder,
   ruamel-yaml,
   setuptools,
   setuptools-scm,
   structlog,
-  tomli,
   yara-python,
   zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "dissect-target";
-  version = "3.23.1";
+  version = "3.24";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.target";
     tag = version;
-    hash = "sha256-WOFtDFCN3OfhEjfhEgwtJN/tQVRGvd2RMQzcKtf0atU=";
+    hash = "sha256-i1oA7UVo880dHJkf19YRcmPV3Lwp1a8RokfRNDZ9gG0=";
     fetchLFS = true;
   };
 
@@ -71,6 +68,7 @@ buildPythonPackage rec {
   dependencies = [
     defusedxml
     dissect-cstruct
+    dissect-database
     dissect-eventlog
     dissect-evidence
     dissect-hypervisor
@@ -88,6 +86,7 @@ buildPythonPackage rec {
       dissect-btrfs
       dissect-cim
       dissect-clfs
+      dissect-database
       dissect-esedb
       dissect-etl
       dissect-extfs
@@ -103,8 +102,7 @@ buildPythonPackage rec {
       ruamel-yaml
       yara-python
       zstandard
-    ]
-    ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+    ];
     yara = [ yara-python ] ++ optional-dependencies.full;
     smb = [ impacket ] ++ optional-dependencies.full;
     mqtt = [ paho-mqtt ] ++ optional-dependencies.full;
