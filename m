From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-branchstack: drop
Date: Mon, 14 Sep 2026 09:06:27 +0000
Message-ID: <563142.patch.50f3f3137b58@nixpkgs.nixlore.dev>
In-Reply-To: <563142@nixpkgs.nixlore.dev>
References: <563142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563142/commits/50f3f3137b5873732d0e6d20c83c1d1f1a2ecde3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchstack/package.nix | 35 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git-branchstack/package.nix

diff --git a/pkgs/by-name/gi/git-branchstack/package.nix b/pkgs/by-name/gi/git-branchstack/package.nix
deleted file mode 100644
index 2f31244788b9..000000000000
--- a/pkgs/by-name/gi/git-branchstack/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  python3Packages,
-}:
-
-let
-  self = python3Packages.buildPythonApplication {
-    pname = "git-branchstack";
-    version = "0.2.0";
-    pyproject = true;
-
-    src = fetchPypi {
-      pname = "git-branchstack";
-      inherit (self) version;
-      hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
-    };
-
-    build-system = with python3Packages; [
-      setuptools
-    ];
-
-    dependencies = with python3Packages; [
-      git-revise
-    ];
-
-    meta = {
-      homepage = "https://github.com/krobelus/git-branchstack";
-      description = "Efficiently manage Git branches without leaving your local branch";
-      license = lib.licenses.mit;
-      maintainers = [ ];
-    };
-  };
-in
-self
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 89baadcde884..ce554627c61c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -994,6 +994,7 @@ mapAliases {
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
   gio-sharp = throw "'gio-sharp' has been removed as it depended on the deprecated GTK 2 engine via Gtk# 2."; # Added 2026-08-10
   gistyc = throw "'gistyc' has been removed because it was deleted upstream and unmaintained in nixpkgs"; # Added 2026-08-15
+  git-branchstack = throw "'git-branchstack' has been removed because it is no longer maintained."; # Added 2026-09-14
   gitAndTools = throw "gitAndTools has been removed, as the packages are now available at the top level"; # Converted to throw 2025-10-26
   gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-22
   gitversion = throw "'gitversion' has been removed because it produced a broken build and was unmaintained"; # Added 2025-08-30
