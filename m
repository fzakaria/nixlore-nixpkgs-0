From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixbang: drop
Date: Thu, 02 Jul 2026 00:39:31 +0000
Message-ID: <537625.patch.4f4b27dabc18@nixpkgs.nixlore.dev>
In-Reply-To: <537625@nixpkgs.nixlore.dev>
References: <537625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537625/commits/4f4b27dabc18ad1a24b4cb3fd313e01ef37bfab1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbang/package.nix | 27 ---------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixbang/package.nix

diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
deleted file mode 100644
index c9523899a724..000000000000
--- a/pkgs/by-name/ni/nixbang/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "nixbang";
-  version = "0.1.2";
-  format = "setuptools";
-  namePrefix = "";
-
-  src = fetchFromGitHub {
-    owner = "madjar";
-    repo = "nixbang";
-    rev = version;
-    sha256 = "1kzk53ry60i814wa6n9y2ni0bcxhbi9p8gdv10b974gf23mhi8vc";
-  };
-
-  meta = {
-    homepage = "https://github.com/madjar/nixbang";
-    description = "Special shebang to run scripts in a nix-shell";
-    mainProgram = "nixbang";
-    maintainers = [ lib.maintainers.madjar ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2437fab8052a..0fcbfc0bcaef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1628,6 +1628,7 @@ mapAliases {
   nix-linter = throw "nix-linter has been removed as it was broken for 3 years and unmaintained upstream"; # Added 2025-09-06
   nix-plugin-pijul = throw "nix-plugin-pijul has been removed due to being discontinued"; # Added 2025-05-18
   nix_2_3 = throw "'nix_2_3' has been removed, because it was unmaintained and insecure."; # Converted to throw 2025-07-24
+  nixbang = throw "'nixbang' has been removed because it was unmaintained upstream. Use nix-shell shebang instead'"; # Added 2026-07-02
   nixfmt-classic =
     (
       if lib.oldestSupportedReleaseIsAtLeast 2605 then
