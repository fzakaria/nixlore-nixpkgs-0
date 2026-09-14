From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nautilus-python: 4.1.0 -> 4.2.0
Date: Mon, 14 Sep 2026 08:22:17 +0000
Message-ID: <563131.patch.326ed9785d1e@nixpkgs.nixlore.dev>
In-Reply-To: <563131@nixpkgs.nixlore.dev>
References: <563131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563131/commits/326ed9785d1efbf81867149dc1cabae19e5db0c4
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates to the release that pins the embedded interpreter to the Python
it was built against and registers each extension module only once.
Without the pin, Py_Initialize() locates the standard library by
searching PATH for "python3", so a pyenv, conda or uv shim of a matching
version wins over the interpreter the loaded libpython belongs to,
importing gi fails and no Python extension loads at all. An extension
reachable from several search directories was also registered once per
directory, showing duplicate menu items and columns.

https://gitlab.gnome.org/GNOME/nautilus-python/-/compare/4.1.0...4.2.0
---
 pkgs/by-name/na/nautilus-python/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nautilus-python/package.nix b/pkgs/by-name/na/nautilus-python/package.nix
index 59781edb3faf..ad7151e8a910 100644
--- a/pkgs/by-name/na/nautilus-python/package.nix
+++ b/pkgs/by-name/na/nautilus-python/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus-python";
-  version = "4.1.0";
+  version = "4.2.0";
 
   outputs = [
     "out"
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus-python/${lib.versions.majorMinor finalAttrs.version}/nautilus-python-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/EpEi8yxoJtohlQJueKu0XHSii1ayA975E9fzKhO4ME=";
+    hash = "sha256-pFubQHptETKK+02KnqAUdYwQDXfoRcyygIgtL35K37w=";
   };
 
   patches = [
