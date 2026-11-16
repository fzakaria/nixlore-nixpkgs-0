From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] clevercsv: use chardet 5
Date: Mon, 16 Nov 2026 14:53:40 +0000
Message-ID: <589054.patch.5d31d3f9e0d8@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/5d31d3f9e0d8469b5c87009c4758da1daa2edd7a
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cl/clevercsv/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 13 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/clevercsv/package.nix

diff --git a/pkgs/by-name/cl/clevercsv/package.nix b/pkgs/by-name/cl/clevercsv/package.nix
new file mode 100644
index 000000000000..c97a66dcc163
--- /dev/null
+++ b/pkgs/by-name/cl/clevercsv/package.nix
@@ -0,0 +1,13 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      chardet = self.chardet_5;
+    }
+  );
+in
+with pythonPackages;
+toPythonApplication clevercsv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dacf9501ba6..2fcff89cac1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1416,8 +1416,6 @@ with pkgs;
       '';
     });
 
-  clevercsv = with python3Packages; toPythonApplication clevercsv;
-
   cleanit = with python3Packages; toPythonApplication cleanit;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
