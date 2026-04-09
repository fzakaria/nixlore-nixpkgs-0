From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emailthreads: drop
Date: Thu, 09 Apr 2026 22:49:09 +0000
Message-ID: <508460.patch.fbdbcf33952a@nixpkgs.nixlore.dev>
In-Reply-To: <508460@nixpkgs.nixlore.dev>
References: <508460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508460/commits/fbdbcf33952ab9cb31c2e931c17726dd0e9f0a67
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emailthreads/default.nix   | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/emailthreads/default.nix

diff --git a/pkgs/development/python-modules/emailthreads/default.nix b/pkgs/development/python-modules/emailthreads/default.nix
deleted file mode 100644
index fdb06f2436cc..000000000000
--- a/pkgs/development/python-modules/emailthreads/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  isPy3k,
-  unittestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "emailthreads";
-  version = "0.1.3";
-  format = "setuptools";
-  disabled = !isPy3k;
-
-  # pypi is missing files for tests
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = "python-emailthreads";
-    rev = "v${version}";
-    hash = "sha256-7BhYS1DQCW9QpG31asPCq5qPyJy+WW2onZpvEHhwQCs=";
-  };
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  env.PKGVER = version;
-
-  meta = {
-    homepage = "https://github.com/emersion/python-emailthreads";
-    description = "Python library to parse and format email threads";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eadwu ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 16c34fd10658..c2769c0e9472 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -187,6 +187,7 @@ mapAliases {
   editdistance-s = throw "editdistance-s has been removed since it was added solely for the identity package, which has moved on to ukkonen"; # added 2025-08-04
   elegy = throw "elegy has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   email_validator = throw "'email_validator' has been renamed to/replaced by 'email-validator'"; # Converted to throw 2025-10-29
+  emailthreads = throw "emailthreads has been removed because the upstream repository was archived in 2024"; # Added 2026-04-09
   embreex = throw "embreex has been removed, as it required embree2"; # added 2025-09-14
   eris = throw "eris has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   et_xmlfile = throw "'et_xmlfile' has been renamed to/replaced by 'et-xmlfile'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd93bc07c70d..3daa8b1c2841 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4972,8 +4972,6 @@ self: super: with self; {
 
   email-validator = callPackage ../development/python-modules/email-validator { };
 
-  emailthreads = callPackage ../development/python-modules/emailthreads { };
-
   embedding-reader = callPackage ../development/python-modules/embedding-reader { };
 
   emborg = callPackage ../development/python-modules/emborg { };
