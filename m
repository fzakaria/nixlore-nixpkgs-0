From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-filer: relax svglib dependency
Date: Sat, 24 Oct 2026 21:37:31 +0000
Message-ID: <578515.patch.b4b55134dd7b@nixpkgs.nixlore.dev>
In-Reply-To: <578515@nixpkgs.nixlore.dev>
References: <578515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578515/commits/b4b55134dd7bc54c55bd95ea5ab689eb0553e294
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.4.4 pins svglib~=1.5.1, which fails the runtime dependency check
against svglib 2.2.0. Upstream pinned it only because svglib 1.6 started
requiring pycairo at install time (django-cms/django-filer#1550), which
doesn't matter here. 3.5.0 replaces svglib with py-svg-hush, which isn't
packaged yet.

https://hydra.nixos.org/build/350414634

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/django-filer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index 25b5cd7bedc3..9c0ae46f9ccc 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "svglib" ];
+
   dependencies = [
     django
     django-polymorphic
