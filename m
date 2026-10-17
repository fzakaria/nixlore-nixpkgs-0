From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] clickgen: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:05 +0000
Message-ID: <575218.patch.047365b32b18@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/047365b32b187cefcc66c0e749acb7ddfc1ba3f9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickgen/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/clickgen/package.nix

diff --git a/pkgs/by-name/cl/clickgen/package.nix b/pkgs/by-name/cl/clickgen/package.nix
new file mode 100644
index 000000000000..0e6cb1333ffe
--- /dev/null
+++ b/pkgs/by-name/cl/clickgen/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.clickgen
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98082247e065..6200aaaf2923 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1335,8 +1335,6 @@ with pkgs;
       '';
     });
 
-  clickgen = with python3Packages; toPythonApplication clickgen;
-
   coloredlogs = with python3Packages; toPythonApplication coloredlogs;
 
   czkawka-full = czkawka.wrapper.override {
