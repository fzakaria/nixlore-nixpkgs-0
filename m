From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yamlfix: move to by-name
Date: Fri, 24 Oct 2025 13:29:57 +0000
Message-ID: <455238.patch.ad8112717c29@nixpkgs.nixlore.dev>
In-Reply-To: <455238@nixpkgs.nixlore.dev>
References: <455238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455238/commits/ad8112717c29a7ca425fd8fefa467e822e1f1af3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlfix/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ya/yamlfix/package.nix

diff --git a/pkgs/by-name/ya/yamlfix/package.nix b/pkgs/by-name/ya/yamlfix/package.nix
new file mode 100644
index 000000000000..a51f5ccde843
--- /dev/null
+++ b/pkgs/by-name/ya/yamlfix/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication yamlfix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a65617f48b5d..248019a6b6e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4307,8 +4307,6 @@ with pkgs;
     fixup_yarn_lock
     ;
 
-  yamlfix = with python3Packages; toPythonApplication yamlfix;
-
   yamllint = with python3Packages; toPythonApplication yamllint;
 
   # To expose more packages for Yi, override the extraPackages arg.
