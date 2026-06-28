From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fontparts: relax setuptools-scm constraint
Date: Sun, 28 Jun 2026 12:22:57 +0000
Message-ID: <536280.patch.1cbe2ecd835a@nixpkgs.nixlore.dev>
In-Reply-To: <536280@nixpkgs.nixlore.dev>
References: <536280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536280/commits/1cbe2ecd835a84e2757babf0efdb0716cf61a2d7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontparts/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fontparts/default.nix b/pkgs/development/python-modules/fontparts/default.nix
index bc6b8c1e797a..91902d689536 100644
--- a/pkgs/development/python-modules/fontparts/default.nix
+++ b/pkgs/development/python-modules/fontparts/default.nix
@@ -31,7 +31,10 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ', "vcs-versioning"' ""
+      --replace-fail ', "vcs-versioning"' "" \
+      --replace-fail 'setuptools_scm[toml]>=3.4,<10' 'setuptools_scm[toml]>=3.4'
+    substituteInPlace setup.cfg \
+      --replace-fail setuptools_scm==9.2.2 setuptools_scm>=9.2.2
   '';
 
   build-system = [
