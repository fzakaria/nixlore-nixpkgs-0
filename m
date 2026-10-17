From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] ldapdomaindump: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:56 +0000
Message-ID: <575218.patch.2d9c122716f7@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2d9c122716f77078bf7fd138bb575c8315649070
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldapdomaindump/package.nix | 1 +
 pkgs/top-level/all-packages.nix            | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ld/ldapdomaindump/package.nix

diff --git a/pkgs/by-name/ld/ldapdomaindump/package.nix b/pkgs/by-name/ld/ldapdomaindump/package.nix
new file mode 100644
index 000000000000..f68597bfb1ec
--- /dev/null
+++ b/pkgs/by-name/ld/ldapdomaindump/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ldapdomaindump
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca76c303d75b..43afffffbbf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2118,8 +2118,6 @@ with pkgs;
 
   importNpmLock = callPackages ../build-support/node/import-npm-lock { };
 
-  ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
-
   leanblueprint = with python3Packages; toPythonApplication leanblueprint;
 
   leanPackages = recurseIntoAttrs (callPackage ../top-level/lean-packages.nix { });
