From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] python3Packages.doubleratchet: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:02:48 +0000
Message-ID: <564599.patch.e735fbd5b274@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/e735fbd5b274c8abfae9c0dd9f16445651475002
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doubleratchet/default.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/doubleratchet/default.nix b/pkgs/development/python-modules/doubleratchet/default.nix
index 1c75a7d2a8a2..103b49125b33 100644
--- a/pkgs/development/python-modules/doubleratchet/default.nix
+++ b/pkgs/development/python-modules/doubleratchet/default.nix
@@ -11,7 +11,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "doubleratchet";
   version = "1.3.0";
   pyproject = true;
@@ -19,12 +19,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "python-doubleratchet";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-iw0JIegwEiBpA/9blGKb0Oh1K3j74A3ZomtMRKgJL0E=";
   };
 
-  strictDeps = true;
-
   build-system = [
     setuptools
   ];
@@ -46,9 +44,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of the Double Ratchet algorithm";
     homepage = "https://github.com/Syndace/python-doubleratchet";
-    changelog = "https://github.com/Syndace/python-doubleratchet/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Syndace/python-doubleratchet/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ axler1 ];
   };
-}
+})
