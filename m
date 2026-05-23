From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.mpris-server: adopt, fixup
Date: Sat, 23 May 2026 23:00:45 +0000
Message-ID: <523480.patch.261eac2ed067@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/261eac2ed067c4e1853a8226be29fbadf4439891
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume quadradical doesn't want to re-assume maintainership simply because I reverted the package drop for my own purposes.
---
 .../python-modules/mpris-server/default.nix       | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
index 12c21f90cd9e..7dfc5029347f 100644
--- a/pkgs/development/python-modules/mpris-server/default.nix
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -9,17 +9,24 @@
   setuptools,
   strenum,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mpris-server";
   version = "0.9.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mpris_server";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-T0ZeDQiYIAhKR8aw3iv3rtwzc+R0PTQuIh6+Hi4rIHQ=";
   };
 
+  postPatch = ''
+    substituteInPlace mpris_server/__init__.py \
+      --replace-fail \
+        "__version__: Final[str] = '0.9.0'" \
+        "__version__: Final[str] = '${finalAttrs.version}'"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -39,6 +46,6 @@ buildPythonPackage rec {
     description = "Publish a MediaPlayer2 MPRIS device to D-Bus";
     homepage = "https://pypi.org/project/mpris-server/";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ quadradical ];
+    maintainers = with lib.maintainers; [ pbsds ];
   };
-}
+})
