From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] update-dotdee: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:06 +0000
Message-ID: <575218.patch.38efe62974df@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/38efe62974df0ff5bf01b454646dfc99ee8eae14
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/update-dotdee/package.nix | 1 +
 pkgs/top-level/all-packages.nix           | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/up/update-dotdee/package.nix

diff --git a/pkgs/by-name/up/update-dotdee/package.nix b/pkgs/by-name/up/update-dotdee/package.nix
new file mode 100644
index 000000000000..a7002fd3ab17
--- /dev/null
+++ b/pkgs/by-name/up/update-dotdee/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.update-dotdee
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06027483a909..04db530da697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2339,8 +2339,6 @@ with pkgs;
     inherit (llvmPackages) stdenv;
   };
 
-  update-dotdee = with python3Packages; toPythonApplication update-dotdee;
-
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
 
   update-resolv-conf = callPackage ../tools/networking/openvpn/update-resolv-conf.nix { };
