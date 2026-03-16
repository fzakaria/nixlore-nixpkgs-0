From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.django-user-sessions: drop
Date: Mon, 16 Mar 2026 04:12:20 +0000
Message-ID: <500291.patch.04472c9d261e@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/04472c9d261e5e2bcf3280fc3e9d9800ff67ebd3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-user-sessions/default.nix          | 32 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-user-sessions/default.nix

diff --git a/pkgs/development/python-modules/django-user-sessions/default.nix b/pkgs/development/python-modules/django-user-sessions/default.nix
deleted file mode 100644
index 3c679e54c725..000000000000
--- a/pkgs/development/python-modules/django-user-sessions/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  fetchFromGitHub,
-  buildPythonPackage,
-  setuptools-scm,
-  lib,
-  django,
-}:
-buildPythonPackage rec {
-  pname = "django-user-sessions";
-  version = "3.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jazzband";
-    repo = "django-user-sessions";
-    tag = version;
-    hash = "sha256-vHLeEmlVil1iJi+YkxL5c04Vq/b5b43tjC2ZcjH4/Ys=";
-  };
-
-  dependencies = [
-    django
-  ];
-
-  build-system = [ setuptools-scm ];
-
-  meta = with lib; {
-    description = "Extend Django sessions with a foreign key back to the user, allowing enumerating all user's sessions.";
-    homepage = "https://github.com/jazzband/django-user-sessions";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9980a978f563..4b0f0802a567 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4412,8 +4412,6 @@ self: super: with self; {
 
   django-types = callPackage ../development/python-modules/django-types { };
 
-  django-user-sessions = callPackage ../development/python-modules/django-user-sessions { };
-
   django-valkey = callPackage ../development/python-modules/django-valkey { };
 
   django-versatileimagefield =
