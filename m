From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python.withPackages: respect package set overrides
Date: Thu, 26 Nov 2026 08:57:12 +0000
Message-ID: <593501.patch.3f41745253d4@nixpkgs.nixlore.dev>
In-Reply-To: <593501@nixpkgs.nixlore.dev>
References: <593501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593501/commits/3f41745253d4c07f745d92d667eb5bc7f5920d95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7bf11f8a9374c0c71b28a7a24a45873d56b112f)
---
 .../interpreters/python/python-packages-base.nix          | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index aeb5582e4c8b..7e002f7954a8 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -207,7 +207,13 @@ in
   inherit toPythonModule toPythonApplication;
   inherit mkPythonMetaPackage mkPythonEditablePackage;
 
-  python = toPythonModule python;
+  python = toPythonModule python // {
+    pkgs = self;
+    withPackages = import ./with-packages.nix {
+      inherit (python) buildEnv;
+      pythonPackages = self;
+    };
+  };
 
   # Don't take pythonPackages from "global" pkgs scope to avoid mixing python versions.
   pythonPackages = self;
