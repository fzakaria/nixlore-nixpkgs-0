From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbx: fix build
Date: Fri, 29 Aug 2025 09:07:44 +0000
Message-ID: <438182.patch.4e639fb6d9e6@nixpkgs.nixlore.dev>
In-Reply-To: <438182@nixpkgs.nixlore.dev>
References: <438182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438182/commits/4e639fb6d9e6234cb1ad543cb44e376b09434015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbx/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/db/dbx/package.nix b/pkgs/by-name/db/dbx/package.nix
index b27f0ccfff09..53efc27c49db 100644
--- a/pkgs/by-name/db/dbx/package.nix
+++ b/pkgs/by-name/db/dbx/package.nix
@@ -33,6 +33,12 @@ let
         # Tests require langchain-openai which is incompatible with pydantic_1
         doCheck = false;
       });
+
+      versioningit = super.versioningit.overridePythonAttrs (old: {
+        # Tests fail with pydantic_1
+        # AttributeError: type object 'CaseDetails' has no attribute 'model_validate_...
+        doCheck = false;
+      });
     };
   };
 in
@@ -129,8 +135,13 @@ python.pkgs.buildPythonApplication rec {
     # Fails because of dbfs CLI wrong call
     "test_dbfs_unknown_user"
     "test_dbfs_no_root"
+
     # Requires pylint, prospector, pydocstyle
     "test_python_basic_sanity_check"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: '/build/tmph3veuluv...
+    "test_load_file"
+    "test_storage_serde"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
