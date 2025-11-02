From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fireworks-ai: use packaged asyncstdlib-fw and betterproto-fw from nixpkgs
Date: Sun, 02 Nov 2025 17:52:15 +0000
Message-ID: <457862.patch.288db06660b4@nixpkgs.nixlore.dev>
In-Reply-To: <457862@nixpkgs.nixlore.dev>
References: <457862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457862/commits/288db06660b463d40d70e417b968590b634d980a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fireworks-ai/default.nix   | 57 +------------------
 1 file changed, 2 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 1610d26d215a..a4562fbff573 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -6,11 +6,9 @@
   # build-system
   pdm-backend,
 
-  # local dependencies
-  black,
-  mypy,
-
   # dependencies
+  asyncstdlib-fw,
+  betterproto-fw,
   grpcio,
   grpclib,
   httpx-sse,
@@ -36,57 +34,6 @@
   tqdm,
 }:
 
-let
-  asyncstdlib-fw = buildPythonPackage rec {
-    pname = "asyncstdlib_fw";
-    version = "3.13.2";
-    pyproject = true;
-
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-Ua0JTCBMWTbDBA84wy/W1UmzkcmA8h8foJW2X7aAah8=";
-    };
-
-    build-system = [
-      pdm-backend
-    ];
-
-    dependencies = [
-      black
-      mypy
-    ];
-
-    pythonImportsCheck = [
-      "asyncstdlib"
-    ];
-  };
-
-  betterproto-fw = buildPythonPackage rec {
-    pname = "betterproto_fw";
-    version = "2.0.3";
-    pyproject = true;
-
-    src = fetchPypi {
-      inherit version pname;
-      hash = "sha256-ut5GchUiTygHhC2hj+gSWKCoVnZrrV8KIKFHTFzba5M=";
-    };
-
-    build-system = [
-      pdm-backend
-    ];
-
-    dependencies = [
-      grpclib
-      python-dateutil
-      typing-extensions
-    ];
-
-    pythonImportsCheck = [
-      "betterproto"
-    ];
-
-  };
-in
 buildPythonPackage rec {
   pname = "fireworks-ai";
   version = "0.17.16";
