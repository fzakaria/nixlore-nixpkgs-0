From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] androguard: override sqlalchemy to unbreak dataset
Date: Tue, 06 Jan 2026 21:52:07 +0000
Message-ID: <477562.patch.99a1d8d30942@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562/commits/99a1d8d30942fc679856035eff56bd2f78c6da22
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/androguard/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix        |  2 --
 2 files changed, 12 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/an/androguard/package.nix

diff --git a/pkgs/by-name/an/androguard/package.nix b/pkgs/by-name/an/androguard/package.nix
new file mode 100644
index 000000000000..a9e9965f5dfd
--- /dev/null
+++ b/pkgs/by-name/an/androguard/package.nix
@@ -0,0 +1,12 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      sqlalchemy = self.sqlalchemy_1_4;
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.androguard
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 235eee08a479..7d71bd16c2e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10048,8 +10048,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  androguard = with python3.pkgs; toPythonApplication androguard;
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
