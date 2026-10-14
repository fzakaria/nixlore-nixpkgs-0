From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyramid: add setuptools_80 to dependencies
Date: Wed, 14 Oct 2026 21:22:52 +0000
Message-ID: <574151.patch.83bfacb2303c@nixpkgs.nixlore.dev>
In-Reply-To: <574151@nixpkgs.nixlore.dev>
References: <574151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574151/commits/83bfacb2303c99304a1c830fa8acfacb9a7d182f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyramid/path.py imports pkg_resources at runtime, and upstream declares
"setuptools < 82" as a dependency for it. It was only a build input, so
importing pyramid failed and broke its dependents (e.g. cornice) now that
pkg_resources was removed from setuptools.

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/pyramid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyramid/default.nix b/pkgs/development/python-modules/pyramid/default.nix
index c04a3e45faee..1c72c8eceb96 100644
--- a/pkgs/development/python-modules/pyramid/default.nix
+++ b/pkgs/development/python-modules/pyramid/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage (finalAttrs: {
     plaster
     plaster-pastedeploy
     repoze-lru
+    # upstream requires setuptools < 82 at runtime for pkg_resources (pyramid/path.py)
+    setuptools_80
     translationstring
     venusian
     webob
