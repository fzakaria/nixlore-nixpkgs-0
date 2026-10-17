From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] molecule: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:02 +0000
Message-ID: <575218.patch.2cc246ffc2bc@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/2cc246ffc2bc4fdb16b88d45ea2f6e77d83ad26d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molecule/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mo/molecule/package.nix

diff --git a/pkgs/by-name/mo/molecule/package.nix b/pkgs/by-name/mo/molecule/package.nix
new file mode 100644
index 000000000000..0cd0bb2f0baf
--- /dev/null
+++ b/pkgs/by-name/mo/molecule/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.molecule
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01aabbf1ec..e4c5629f7a0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2194,8 +2194,6 @@ with pkgs;
 
   mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
 
-  molecule = with python3Packages; toPythonApplication molecule;
-
   moreutils = callPackage ../tools/misc/moreutils {
     docbook-xsl = docbook_xsl;
   };
