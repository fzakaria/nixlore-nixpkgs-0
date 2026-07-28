From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: fix build
Date: Tue, 28 Jul 2026 01:30:35 +0000
Message-ID: <546514.patch.b498bb02f163@nixpkgs.nixlore.dev>
In-Reply-To: <546514@nixpkgs.nixlore.dev>
References: <546514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546514/commits/b498bb02f1631e06caa56d5c5efc65a2ce573116
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current python3Packages.setuptools is too new for this constraint.
Further, `pythonRelaxDeps` does not seem to apply to
`build-system.requires`, so cannot be used.
---
 pkgs/development/python-modules/ultralytics/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index b4ab1b2b0d7a..97c051b3d0eb 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -44,6 +44,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vaedx45NlFi2RbrQj16M0bAWuSz+ZlVL8Ivykp54mQU=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail '"setuptools>=70.0.0,<=82.0.1"' '"setuptools"'
+  '';
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
