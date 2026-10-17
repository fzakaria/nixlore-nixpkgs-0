From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] patool: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:24 +0000
Message-ID: <575218.patch.2cb80431b7fb@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2cb80431b7fb96887ff7197fb944c2b96f2ac1c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patool/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pa/patool/package.nix

diff --git a/pkgs/by-name/pa/patool/package.nix b/pkgs/by-name/pa/patool/package.nix
new file mode 100644
index 000000000000..fd3489e7b5c1
--- /dev/null
+++ b/pkgs/by-name/pa/patool/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.patool
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae38948a0a82..05e3709f5783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1500,8 +1500,6 @@ with pkgs;
 
   inherit (ocamlPackages) patdiff;
 
-  patool = with python3Packages; toPythonApplication patool;
-
   pixcat = with python3Packages; toPythonApplication pixcat;
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
