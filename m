From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] md2pdf: include optional-dependencies.cli
Date: Sun, 08 Feb 2026 16:46:56 +0000
Message-ID: <488393.patch.2eae58c2bd9f@nixpkgs.nixlore.dev>
In-Reply-To: <488393@nixpkgs.nixlore.dev>
References: <488393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488393/commits/2eae58c2bd9f7ed8b93d4f25d721529fad1aa846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md2pdf/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/md/md2pdf/package.nix

diff --git a/pkgs/by-name/md/md2pdf/package.nix b/pkgs/by-name/md/md2pdf/package.nix
new file mode 100644
index 000000000000..32e608f76b83
--- /dev/null
+++ b/pkgs/by-name/md/md2pdf/package.nix
@@ -0,0 +1,9 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.md2pdf.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli;
+  })
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7f8486efcc7..33255de8e72a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2820,8 +2820,6 @@ with pkgs;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  md2pdf = with python3Packages; toPythonApplication md2pdf;
-
   mdcat = callPackage ../tools/text/mdcat {
     inherit (python3Packages) ansi2html;
   };
