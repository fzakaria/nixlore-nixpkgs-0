From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] tabview: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:09 +0000
Message-ID: <575218.patch.346d23717206@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/346d237172063a0b8d0734785e6ada4544c98f11
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabview/package.nix | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ta/tabview/package.nix

diff --git a/pkgs/by-name/ta/tabview/package.nix b/pkgs/by-name/ta/tabview/package.nix
new file mode 100644
index 000000000000..d14a74b6105a
--- /dev/null
+++ b/pkgs/by-name/ta/tabview/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.tabview
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac07cd8b8947..b4beb3a5733a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2422,8 +2422,6 @@ with pkgs;
   playwright-driver = (callPackage ../development/web/playwright/driver.nix { }).playwright-core;
   playwright-test = (callPackage ../development/web/playwright/driver.nix { }).playwright-test;
 
-  tabview = with python3Packages; toPythonApplication tabview;
-
   tdarrPackages = callPackage ../tools/misc/tdarr { };
 
   tdarr-server = tdarrPackages.server;
