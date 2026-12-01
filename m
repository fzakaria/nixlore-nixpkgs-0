From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyrefly: 1.4.1 -> 1.5.1
Date: Tue, 01 Dec 2026 06:54:18 +0000
Message-ID: <595980.patch.e29b6b050bad@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980/commits/e29b6b050bad14607252f69976aea8e532cd3102
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/fix-shebang.patch | 10 +++++-----
 pkgs/by-name/py/pyrefly/package.nix       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/py/pyrefly/fix-shebang.patch b/pkgs/by-name/py/pyrefly/fix-shebang.patch
index 78146ffaba82..32505ad2ef54 100644
--- a/pkgs/by-name/py/pyrefly/fix-shebang.patch
+++ b/pkgs/by-name/py/pyrefly/fix-shebang.patch
@@ -1,12 +1,12 @@
 diff --git a/pyrefly/lib/test/python_env.rs b/pyrefly/lib/test/python_env.rs
 --- a/pyrefly/lib/test/python_env.rs
 +++ b/pyrefly/lib/test/python_env.rs
-@@ -279,7 +279,7 @@ impl PythonEnv {
+@@ -327,7 +327,7 @@ impl TestVenv {
+     #[cfg(unix)]
+     fn write_mock_interpreter(&self, query_response: &str) -> PathBuf {
          let script = format!(
 -            r#"#!/usr/bin/env bash
 +            r#"#!@bash@
- if [[ "$1" == "-c" && "$2" == *"import importlib.metadata, json, sys, sysconfig"* ]]; then
-     cat << 'EOF'
- {response}
- EOF
+ if [[ "$1" == "-c" && "$2" == *"distribution_urls"* ]]; then
+ {query_response}
  else
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index dc10e8a3ede1..76fa0162fdde 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -14,18 +14,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
-  version = "1.4.1";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "pyrefly-org";
     repo = "pyrefly";
     tag = finalAttrs.version;
-    hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
+    hash = "sha256-61Ig/d1+vLfNp99Xf/YTJCPJKlVZDnlGaqSMSO3WZw8=";
   };
 
   buildAndTestSubdir = "pyrefly";
 
-  cargoHash = "sha256-PQ4O4gBDXouiKaBgH7RFrWSdM9gcBFBGJxcSA+n/BwI=";
+  cargoHash = "sha256-cA/eaPjPaifQ8/Di7d949nKHJieuqVbytDeGYfgP/Uk=";
 
   nativeBuildInputs = [
     pkg-config
