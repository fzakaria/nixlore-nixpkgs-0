From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] gdown: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:35 +0000
Message-ID: <575218.patch.6ae9888f430d@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/6ae9888f430d8f72dec407fa40999804e98f3020
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdown/package.nix | 1 +
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdown/package.nix

diff --git a/pkgs/by-name/gd/gdown/package.nix b/pkgs/by-name/gd/gdown/package.nix
new file mode 100644
index 000000000000..87c0a045d7c0
--- /dev/null
+++ b/pkgs/by-name/gd/gdown/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.gdown
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8376479de6a4..1e0d4c0233d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1902,8 +1902,6 @@ with pkgs;
 
   gparted-full = gparted.override { withAllTools = true; };
 
-  gdown = with python3Packages; toPythonApplication gdown;
-
   gprof2dot = with python3Packages; toPythonApplication gprof2dot;
 
   grails = callPackage ../development/web/grails { jdk = null; };
