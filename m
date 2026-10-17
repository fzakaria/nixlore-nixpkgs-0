From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] unify: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:28 +0000
Message-ID: <575218.patch.ee2ada9080a8@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/ee2ada9080a88e1add22f1504ef874f8de46643d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unify/package.nix | 1 +
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unify/package.nix

diff --git a/pkgs/by-name/un/unify/package.nix b/pkgs/by-name/un/unify/package.nix
new file mode 100644
index 000000000000..8c38eccb2848
--- /dev/null
+++ b/pkgs/by-name/un/unify/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.unify
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed33e47e60a..940382a9ac37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1583,8 +1583,6 @@ with pkgs;
     enableWispr = false;
   };
 
-  unify = with python3Packages; toPythonApplication unify;
-
   inherit (import ../development/libraries/libsbsms pkgs)
     libsbsms
     libsbsms_2_0_2
