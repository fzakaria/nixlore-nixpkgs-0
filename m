From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.icalendar-compatibility: use finalAttrs
Date: Tue, 17 Nov 2026 14:51:22 +0000
Message-ID: <589544.patch.f8f054c62902@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/f8f054c62902decc066b438eb67cbfffdf3e413a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/icalendar-compatibility/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
index 4a0616c35bf8..ebd60ab964f8 100644
--- a/pkgs/development/python-modules/icalendar-compatibility/default.nix
+++ b/pkgs/development/python-modules/icalendar-compatibility/default.nix
@@ -9,7 +9,7 @@
   git,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "icalendar-compatibility";
   version = "0.1.5";
   pyproject = true;
@@ -17,14 +17,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "icalendar_compatibility";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rHx4wuLKSBI3/3ShxtpyyuK+iWULpbzfDN8DCNUryHg=";
   };
 
   # hatch-vcs tries to read the current git commit hash
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'dynamic = ["urls", "version"]' 'version = "${version}"'
+      --replace 'dynamic = ["urls", "version"]' 'version = "${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -48,10 +48,10 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
-    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${src.rev}/docs/changes.rst";
+    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.rev}/docs/changes.rst";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ erictapen ];
     teams = with lib.teams; [ ngi ];
   };
 
-}
+})
