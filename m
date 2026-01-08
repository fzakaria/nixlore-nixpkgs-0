From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmpythontools: disable under Python 3.14
Date: Thu, 08 Jan 2026 23:33:45 +0000
Message-ID: <478229.patch.afd862381771@nixpkgs.nixlore.dev>
In-Reply-To: <478229@nixpkgs.nixlore.dev>
References: <478229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478229/commits/afd8623817711fc8cb6ab4ef2aa7827baf3ba9de
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmpythontools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
index cdf2598369e9..42e3b8edd896 100644
--- a/pkgs/development/python-modules/osmpythontools/default.nix
+++ b/pkgs/development/python-modules/osmpythontools/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   beautifulsoup4,
   geojson,
   lxml,
@@ -25,6 +26,9 @@ buildPythonPackage rec {
     hash = "sha256-ajZJSuMbku08vHvn4fqsLqCS/E2XR3uVqiH7R1GHH5o=";
   };
 
+  # Will require an update to support 3.14
+  disabled = pythonAtLeast "3.14";
+
   build-system = [ setuptools ];
 
   dependencies = [
