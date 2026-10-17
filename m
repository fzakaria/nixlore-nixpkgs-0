From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] humanfriendly: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:43 +0000
Message-ID: <575218.patch.d84d467b802e@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/d84d467b802edb88c881f211c8589f52937b400d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humanfriendly/package.nix | 1 +
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hu/humanfriendly/package.nix

diff --git a/pkgs/by-name/hu/humanfriendly/package.nix b/pkgs/by-name/hu/humanfriendly/package.nix
new file mode 100644
index 000000000000..53c112eb550e
--- /dev/null
+++ b/pkgs/by-name/hu/humanfriendly/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.humanfriendly
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a0aa32e1d55..ec1818ad95da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1958,8 +1958,6 @@ with pkgs;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
-  humanfriendly = with python3Packages; toPythonApplication humanfriendly;
-
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
   hyphen = callPackage ../development/libraries/hyphen { };
