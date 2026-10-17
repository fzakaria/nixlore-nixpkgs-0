From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meson-python: 0.20.0 -> 0.22.1
Date: Sat, 17 Oct 2026 03:50:14 +0000
Message-ID: <575113.patch.336f7b059dcd@nixpkgs.nixlore.dev>
In-Reply-To: <575113@nixpkgs.nixlore.dev>
References: <575113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575113/commits/336f7b059dcd03136b57916c39851fb37e49a102
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mesonbuild/meson-python/blob/0.22.1/CHANGELOG.rst

Assisted-by: gpt-6.1-sol (high, codex)
---
 .../python-modules/meson-python/default.nix        | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index b618b5a5856a..1695fb53ed6c 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage rec {
   pname = "meson-python";
-  version = "0.20.0";
+  version = "0.22.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "meson_python";
-    hash = "sha256-bZcmrmzTfiLyEMdLNkswGApowgRC6X/wnzxWakFK9zg=";
+    hash = "sha256-UsiGKLDlZxWS3CMGYT+19vNhX9JN7wWbmJTxQ7f5oTk=";
   };
 
   build-system = [
@@ -51,6 +51,16 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  # For the ld-wrapper to work, we need to use pure rpaths.
+  # Ones under $out will do (even though there's no native library in it)
+  preCheck = ''
+    substituteInPlace tests/test_wheel.py \
+      --replace-fail /usr/lib/test-ldflags "$out/lib/test-ldflags" \
+      --replace-fail /usr/local/lib "$out/lib"
+    substituteInPlace tests/packages/purelib-and-platlib/meson.build \
+      --replace-fail /usr/local/lib "$out/lib"
+  '';
+
   setupHooks = [ ./add-build-flags.sh ];
 
   meta = {
