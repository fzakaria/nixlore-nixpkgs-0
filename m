From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.faraday-agent-parameters-types: 1.8.0 -> 1.8.1
Date: Sun, 03 Aug 2025 21:04:27 +0000
Message-ID: <430759.patch.71704a335640@nixpkgs.nixlore.dev>
In-Reply-To: <430759@nixpkgs.nixlore.dev>
References: <430759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430759/commits/71704a33564007385dcfd3a1c0aa89829733fcae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/infobyte/faraday_agent_parameters_types/blob/1.8.1/CHANGELOG.md
---
 .../faraday-agent-parameters-types/default.nix           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix b/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
index 441ff8ce3327..b30decb96819 100644
--- a/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
+++ b/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
@@ -5,24 +5,23 @@
   marshmallow,
   packaging,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   validators,
 }:
 
 buildPythonPackage rec {
   pname = "faraday-agent-parameters-types";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "faraday_agent_parameters_types";
     inherit version;
-    hash = "sha256-ZyTaQN6T+F8QKPuTfGcEtdKM/2hvtekghG4UwtER02A=";
+    hash = "sha256-o4N1op+beeoM0GGtcQGWNfFt6SMDohiNnOyD8lWzuk0=";
   };
 
+  pythonRelaxDeps = [ "validators" ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-warn '"pytest-runner",' ""
