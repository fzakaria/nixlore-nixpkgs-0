From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zscroll: drop
Date: Fri, 29 May 2026 21:44:55 +0000
Message-ID: <525724.patch.c580aa919cb6@nixpkgs.nixlore.dev>
In-Reply-To: <525724@nixpkgs.nixlore.dev>
References: <525724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525724/commits/c580aa919cb696a41b28e9e95eb5c1845db0b916
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zscroll/package.nix | 34 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/zs/zscroll/package.nix

diff --git a/pkgs/by-name/zs/zscroll/package.nix b/pkgs/by-name/zs/zscroll/package.nix
deleted file mode 100644
index ecc1f523ddb6..000000000000
--- a/pkgs/by-name/zs/zscroll/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  python3,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "zscroll";
-  version = "2.0.1";
-  format = "setuptools";
-
-  # don't prefix with python version
-  namePrefix = "";
-
-  src = fetchFromGitHub {
-    owner = "noctuid";
-    repo = "zscroll";
-    rev = finalAttrs.version;
-    sha256 = "sha256-gEluWzCbztO4N1wdFab+2xH7l9w5HqZVzp2LrdjHSRM=";
-  };
-
-  doCheck = false;
-
-  propagatedBuildInputs = [ python3 ];
-
-  meta = {
-    description = "Text scroller for use with panels and shells";
-    mainProgram = "zscroll";
-    homepage = "https://github.com/noctuid/zscroll";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3d4c509b845b..07f217980ce8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2663,6 +2663,7 @@ mapAliases {
   zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-12-09
   zotify = throw "zotify has been removed due to lack of upstream maintenance"; # Added 2025-09-26
   zq = throw "zq has been replaced by zed"; # Converted to throw 2025-10-26
+  zscroll = throw "zscroll has been removed due to lack of maintenance."; # Added 2026-05-29
   zsh-git-prompt = throw "zsh-git-prompt was removed as it is unmaintained upstream"; # Added 2025-08-28
   zulu23 = throw "Zulu OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-14
   zulu24 = throw "Zulu OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-11-14
