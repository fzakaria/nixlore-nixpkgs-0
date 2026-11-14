From: "Samir Rashid" <Samir-Rashid@godsped.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latte-integrale: fix C++20 compiling
Date: Sat, 14 Nov 2026 05:02:11 +0000
Message-ID: <587968.patch.92f9d789b2ad@nixpkgs.nixlore.dev>
In-Reply-To: <587968@nixpkgs.nixlore.dev>
References: <587968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587968/commits/92f9d789b2ad4100b25aafc5283e29758e2a778e
X-GitHub-Login: Samir-Rashid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor a patch to fix building against the C++20 standard.
---
 .../la/latte-integrale/cpp20-char-array.patch | 53 +++++++++++++++++++
 pkgs/by-name/la/latte-integrale/package.nix   |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/la/latte-integrale/cpp20-char-array.patch

diff --git a/pkgs/by-name/la/latte-integrale/cpp20-char-array.patch b/pkgs/by-name/la/latte-integrale/cpp20-char-array.patch
new file mode 100644
index 000000000000..4e0676b8c72e
--- /dev/null
+++ b/pkgs/by-name/la/latte-integrale/cpp20-char-array.patch
@@ -0,0 +1,53 @@
+--- a/code/latte/ReadingFile.cpp
++++ b/code/latte/ReadingFile.cpp
+@@ -401,7 +401,7 @@
+   int dim, constrains;
+   string tmp;
+   ZZ zztmp;
+-  char* tmpString = new char[200];
++  char tmpString[200];
+   while(tmp != "begin") getline(in, tmp);
+   in >> zztmp;
+   conv(constrains, zztmp);
+@@ -437,7 +437,6 @@
+     cerr << "Your input file contains non-number!" << endl;
+     exit (1);
+   }
+-  delete [] tmpString;
+   return ;
+ }
+ 
+@@ -453,7 +452,7 @@
+   
+   ifstream in(InputFile);
+   int i, len, flag = 0;
+-  char* tmpString = new char[200];
++  char tmpString[200];
+   while(in >> tmpString)
+     {
+       len = strlen(tmpString);
+@@ -482,7 +481,6 @@
+     cerr << "Your input file contains non-number!" << endl;
+     exit (1);
+   }
+-  delete [] tmpString;
+   return ;
+ }
+ /* ----------------------------------------------------------------- */
+@@ -496,7 +494,7 @@
+   
+   ifstream in(InputFile);
+   int i, len, flag = 0;
+-  char* tmpString = new char[200];
++  char tmpString[200];
+   while(in >> tmpString)
+     {
+       len = strlen(tmpString);
+@@ -524,7 +522,6 @@
+     cerr << "Your input file contains non-number!" << endl;
+     exit (1);
+   }
+-  delete [] tmpString;
+   return ;
+ }
+ 
diff --git a/pkgs/by-name/la/latte-integrale/package.nix b/pkgs/by-name/la/latte-integrale/package.nix
index 57060b7864e9..b7e0c34d55ee 100644
--- a/pkgs/by-name/la/latte-integrale/package.nix
+++ b/pkgs/by-name/la/latte-integrale/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
       excludes = [ "code/latte/sqlite/IntegrationDB.h" ];
       hash = "sha256-i7c11y54OLuJ0m7PBnhEoAzJzxC842JU7A6TOtTz06k=";
     })
+    # C++20 compat
+    ./cpp20-char-array.patch
   ];
 
   buildInputs = [
