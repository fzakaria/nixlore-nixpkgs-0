From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-oauth-toolkit: fix build
Date: Sat, 14 Nov 2026 04:36:12 +0000
Message-ID: <587962.patch.799c365f9bb7@nixpkgs.nixlore.dev>
In-Reply-To: <587962@nixpkgs.nixlore.dev>
References: <587962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587962/commits/799c365f9bb7f7426e37f0c33fac04994599aadf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-oauth-toolkit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index f58ab7ac79b4..d70b0a792e02 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -47,7 +47,6 @@ buildPythonPackage (finalAttrs: {
     export DJANGO_SETTINGS_MODULE=tests.settings
     # See below about xdist
     substituteInPlace pyproject.toml \
-      --replace-fail '    "-n", "auto",' "" \
       --replace-fail '    "--dist", "loadfile",' ""
   '';
 
