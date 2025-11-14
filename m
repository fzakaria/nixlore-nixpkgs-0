From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] manim: pin av at 13.1.0
Date: Fri, 14 Nov 2025 15:04:20 +0000
Message-ID: <461602.patch.cd3e1beac58d@nixpkgs.nixlore.dev>
In-Reply-To: <461602@nixpkgs.nixlore.dev>
References: <461602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461602/commits/cd3e1beac58da637c28b3f134714670827fe153b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manim/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix   |  2 --
 2 files changed, 12 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ma/manim/package.nix

diff --git a/pkgs/by-name/ma/manim/package.nix b/pkgs/by-name/ma/manim/package.nix
new file mode 100644
index 000000000000..631cbbf2ffeb
--- /dev/null
+++ b/pkgs/by-name/ma/manim/package.nix
@@ -0,0 +1,12 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      av = self.av_13;
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.manim
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52e3564b51b3..a1bc4374bf88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11143,8 +11143,6 @@ with pkgs;
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix { };
 
-  manim = python3Packages.toPythonApplication python3Packages.manim;
-
   manim-slides =
     (python3Packages.toPythonApplication python3Packages.manim-slides).overridePythonAttrs
       (oldAttrs: {
