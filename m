From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routersploit: 3.4.1-unstable-2025-04-24 -> 3.4.7
Date: Fri, 18 Jul 2025 19:16:17 +0000
Message-ID: <426464.patch.62dcae798263@nixpkgs.nixlore.dev>
In-Reply-To: <426464@nixpkgs.nixlore.dev>
References: <426464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426464/commits/62dcae798263a673729c540143d94ba15f962f20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routersploit/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/routersploit/package.nix b/pkgs/by-name/ro/routersploit/package.nix
index 02a5c29df245..37b2df1807ac 100644
--- a/pkgs/by-name/ro/routersploit/package.nix
+++ b/pkgs/by-name/ro/routersploit/package.nix
@@ -6,26 +6,24 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "routersploit";
-  version = "3.4.1-unstable-2025-04-24";
+  version = "3.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "threat9";
     repo = "routersploit";
-    rev = "0bf837f67ed2131077c4192c21909104aab9f13d";
-    hash = "sha256-IET0vL0VVP9ZNn75hKdTCiEmOZRHHYICykhzW2g3LEg=";
+    tag = "v${version}";
+    hash = "sha256-10NBSY/mYjOWoz2XCJ1UvXUIYUW4csRJHHtDlWMO420=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
-    future
     paramiko
     pycryptodome
     pysnmp
     requests
     setuptools
-    standard-telnetlib
   ];
 
   # Tests are out-dated and support for newer pysnmp is not implemented yet
