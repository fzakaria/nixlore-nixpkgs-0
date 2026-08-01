From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whoisdomain: 1.20260326.1 -> 2.20260709.1
Date: Sat, 01 Aug 2026 21:05:49 +0000
Message-ID: <548216.patch.fd227d64bd0d@nixpkgs.nixlore.dev>
In-Reply-To: <548216@nixpkgs.nixlore.dev>
References: <548216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548216/commits/fd227d64bd0d3addfe69d2570117341e20f9ef2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mboot-github/WhoisDomain/releases/tag/2.20260709.1
---
 .../python-modules/whoisdomain/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index af02b7787481..f67f132336bc 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -3,22 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  tld,
+  whodap,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "whoisdomain";
-  version = "1.20260326.1";
+  version = "2.20260709.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = finalAttrs.version;
-    hash = "sha256-4EWxQq88RWH3yQYVfo07U7jG5ws+SJ7SAq2Mc8nyeRU=";
+    hash = "sha256-9oXKqMdZZFC0orrWMgcpL1mmJil3ENRY5fZjlISupF0=";
   };
 
   build-system = [ hatchling ];
 
+  dependencies = [
+    tld
+    whodap
+  ];
+
   pythonImportsCheck = [ "whoisdomain" ];
 
   # Tests require network access
