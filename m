From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vdirsyncer: include optional dependencies
Date: Thu, 09 Jul 2026 02:47:00 +0000
Message-ID: <539799.patch.9ab30a27e62e@nixpkgs.nixlore.dev>
In-Reply-To: <539799@nixpkgs.nixlore.dev>
References: <539799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539799/commits/9ab30a27e62e3f878fb0ced266ae85c21122df33
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdirsyncer/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix        |  2 --
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vd/vdirsyncer/package.nix

diff --git a/pkgs/by-name/vd/vdirsyncer/package.nix b/pkgs/by-name/vd/vdirsyncer/package.nix
new file mode 100644
index 000000000000..80f9ef67ce0a
--- /dev/null
+++ b/pkgs/by-name/vd/vdirsyncer/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.vdirsyncer.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ lib.concatAttrValues old.optional-dependencies;
+  })
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4cbba225ac2..6a0af65066fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9577,8 +9577,6 @@ with pkgs;
 
   uuagc = haskell.lib.compose.justStaticExecutables haskellPackages.uuagc;
 
-  vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
-
   vim = vimUtils.makeCustomizable (
     callPackage ../applications/editors/vim {
     }
