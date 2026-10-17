From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] hassil: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:40 +0000
Message-ID: <575218.patch.97b9f81a77d2@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/97b9f81a77d25b95f898b47bdc5fd8029e8cfc98
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hassil/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ha/hassil/package.nix

diff --git a/pkgs/by-name/ha/hassil/package.nix b/pkgs/by-name/ha/hassil/package.nix
new file mode 100644
index 000000000000..1c1612a3239c
--- /dev/null
+++ b/pkgs/by-name/ha/hassil/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.hassil
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24513df7994a..730b46789697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1925,8 +1925,6 @@ with pkgs;
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
 
-  hassil = with python3Packages; toPythonApplication hassil;
-
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
   hdf5 = callPackage ../tools/misc/hdf5 {
