From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.fontparts: unpin setuptools-scm
Date: Sun, 28 Jun 2026 12:23:01 +0000
Message-ID: <536281.patch.4f39574b549e@nixpkgs.nixlore.dev>
In-Reply-To: <536281@nixpkgs.nixlore.dev>
References: <536281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536281/commits/4f39574b549ef678d7b2318515746d82f087d587
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontparts/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fontparts/default.nix b/pkgs/development/python-modules/fontparts/default.nix
index bc6b8c1e797a..43bf78c3dd3b 100644
--- a/pkgs/development/python-modules/fontparts/default.nix
+++ b/pkgs/development/python-modules/fontparts/default.nix
@@ -31,7 +31,10 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ', "vcs-versioning"' ""
+      --replace-fail ', "vcs-versioning"' "" \
+      --replace-fail "setuptools_scm[toml]>=3.4,<10" "setuptools_scm[toml]"
+    substituteInPlace setup.cfg \
+      --replace-fail "setuptools_scm==9.2.2" "setuptools_scm"
   '';
 
   build-system = [
