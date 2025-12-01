From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec: disable autologs by default
Date: Mon, 01 Dec 2025 12:41:06 +0000
Message-ID: <466799.patch.d8fc71bf33b8@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799/commits/d8fc71bf33b80bb1806ac346dc7968497b65df0b
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chipsec/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
index a012e336d343..1d31e5684fa9 100644
--- a/pkgs/tools/security/chipsec/default.nix
+++ b/pkgs/tools/security/chipsec/default.nix
@@ -7,6 +7,9 @@
   nasm,
   python3,
   withDriver ? false,
+  # If this is disabled, you need to manually provide logs output with `-l`,
+  # else if it's enabled, they will be automatically created in `/tmp/chipsec`.
+  withAutoLogs ? false,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -21,7 +24,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-8QiFIk9bq/yX26jw9aOd6wtt+WDUwfLBUVD5hL30RKE=";
   };
 
-  patches = [
+  patches = lib.optionals withAutoLogs [
     ./log-path.diff
   ];
 
@@ -63,6 +66,10 @@ python3.pkgs.buildPythonApplication rec {
     popd
   '';
 
+  makeWrapperArgs = lib.optionalString (!withAutoLogs) [
+    "--add-flags -nl" # don't save logs automatically
+  ];
+
   pythonImportsCheck = [
     "chipsec"
   ];
