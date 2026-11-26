From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-currentuser: relax setuptools build constraint
Date: Thu, 26 Nov 2026 19:51:48 +0000
Message-ID: <593797.patch.97fbf8fdc27a@nixpkgs.nixlore.dev>
In-Reply-To: <593797@nixpkgs.nixlore.dev>
References: <593797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593797/commits/97fbf8fdc27a0a8816b7a5630ef245a2684226b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 21faf35ff270d14aff63edef097cd0f41a45dc09)
---
 .../python-modules/django-currentuser/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-currentuser/default.nix b/pkgs/development/python-modules/django-currentuser/default.nix
index dff62ccdc31e..6b77b848680d 100644
--- a/pkgs/development/python-modules/django-currentuser/default.nix
+++ b/pkgs/development/python-modules/django-currentuser/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-1fg1KRu685hnAyHCOKKqvwU/K8Sm4D7/TRKLBI2tBu0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools<81"' '"setuptools"'
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
