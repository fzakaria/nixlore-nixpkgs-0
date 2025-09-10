From: "Jared Biel" <961717+jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog_trace: 0.97.0 -> 1.12.0
Date: Wed, 10 Sep 2025 20:14:12 +0000
Message-ID: <441874.patch.e924d2ce881a@nixpkgs.nixlore.dev>
In-Reply-To: <441874@nixpkgs.nixlore.dev>
References: <441874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441874/commits/e924d2ce881a2db8c84bda9b9007b6dbc09db5d9
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/datadog_trace/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index a08d01603e36..72ca35070349 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -14,19 +14,19 @@
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "0.97.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-Kx2HaWvRT+mFIs0LAAptx6nm9DQ83QEuyHNcEPEr7A4=";
+    hash = "sha256-sjr/kL4mlmASE+L3vcEyOdrgUBi13S5+/oq+3EwZQFA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-cwhE6M8r8QnrIiNgEekI25GcKTByySrZsigPd9/Fq7o=";
+    hash = "sha256-P/WOTKfyeG20/1a+Uf5a5C/gBnqiquIJSvmq3xLkzCE=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-O2";
@@ -55,6 +55,5 @@ buildPecl rec {
       bsd3
     ];
     teams = [ lib.teams.php ];
-    broken = lib.versionAtLeast php.version "8.4";
   };
 }
