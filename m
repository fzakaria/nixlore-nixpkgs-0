From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] leanblueprint: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:57 +0000
Message-ID: <575218.patch.2530162e786d@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2530162e786d0514e761bc0f47556b458d40fd18
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leanblueprint/package.nix | 1 +
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/le/leanblueprint/package.nix

diff --git a/pkgs/by-name/le/leanblueprint/package.nix b/pkgs/by-name/le/leanblueprint/package.nix
new file mode 100644
index 000000000000..53bf88a29b03
--- /dev/null
+++ b/pkgs/by-name/le/leanblueprint/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.leanblueprint
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43afffffbbf0..f204815bcecb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2118,8 +2118,6 @@ with pkgs;
 
   importNpmLock = callPackages ../build-support/node/import-npm-lock { };
 
-  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
-
   leanPackages = recurseIntoAttrs (callPackage ../top-level/lean-packages.nix { });
 
   inherit (callPackage ../development/tools/lerna { })
