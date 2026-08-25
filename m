From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python.withPackages: respect package set overrides
Date: Tue, 25 Aug 2026 00:00:47 +0000
Message-ID: <556255.patch.c7bf11f8a937@nixpkgs.nixlore.dev>
In-Reply-To: <556255@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255/commits/c7bf11f8a9374c0c71b28a7a24a45873d56b112f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/python-packages-base.nix          | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 68b10dfc8c6a..07faada06e46 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -210,7 +210,13 @@ in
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
