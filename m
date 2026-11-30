From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] snowflake-cli: pin snowflake-connector-python at 4.8.1
Date: Mon, 30 Nov 2026 23:09:15 +0000
Message-ID: <595841.patch.145d58abf8e7@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/145d58abf8e77d25b5a71cd9c82cc5efef608191
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream can't use the newer release yet
---
 pkgs/by-name/sn/snowflake-cli/package.nix | 55 ++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 3aebd0a5b591..e33dc1d844ed 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3Packages,
+  python3,
   fetchFromGitHub,
   installShellFiles,
   stdenv,
@@ -8,6 +8,59 @@
 }:
 
 let
+  python' = python3.override {
+    self = python';
+    packageOverrides = final: prev: {
+      snowflake-connector-python = final.buildPythonPackage {
+        pname = "snowflake-connector-python";
+        version = "4.8.1";
+        pyproject = true;
+
+        src = fetchFromGitHub {
+          owner = "snowflakedb";
+          repo = "snowflake-connector-python";
+          tag = "v4.8.1";
+          hash = "sha256-Jz2HzSwio1RNx5Fl7QX+1AQ43DYsnLZHnC8BJTreLiU=";
+        };
+
+        build-system = with final; [
+          cython
+          setuptools
+        ];
+
+        dependencies = with final; [
+          asn1crypto
+          boto3
+          botocore
+          certifi
+          charset-normalizer
+          cryptography
+          filelock
+          idna
+          packaging
+          platformdirs
+          pyjwt
+          pyopenssl
+          pytz
+          requests
+          sortedcontainers
+          tomlkit
+          typing-extensions
+        ];
+
+        pythonRelaxDeps = [ "pyopenssl" ];
+
+        # Only the extra pinned by snowflake-cli upstream
+        optional-dependencies = {
+          secure-local-storage = [ final.keyring ];
+        };
+
+        doCheck = false;
+      };
+    };
+  };
+  python3Packages = python'.pkgs;
+
   # RuntimeError: There is no active click context
   # Upstream pins click==8.1.8 and typer==0.17.3, see https://github.com/snowflakedb/snowflake-cli/issues/3175
   click_8_1 = python3Packages.click.overridePythonAttrs (_old: rec {
