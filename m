From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deptry: add pyprojectVersionPatchHook
Date: Sun, 02 Aug 2026 21:35:14 +0000
Message-ID: <548581.patch.764f15e0ef17@nixpkgs.nixlore.dev>
In-Reply-To: <548581@nixpkgs.nixlore.dev>
References: <548581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548581/commits/764f15e0ef1735b9bec91fbfde7518eab49a0843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deptry/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deptry/default.nix b/pkgs/development/python-modules/deptry/default.nix
index 3fef82922dfc..b2771b13bd5e 100644
--- a/pkgs/development/python-modules/deptry/default.nix
+++ b/pkgs/development/python-modules/deptry/default.nix
@@ -6,9 +6,10 @@
   colorama,
   fetchFromGitHub,
   packaging,
-  python,
+  pyprojectVersionPatchHook,
   pytest-xdist,
   pytestCheckHook,
+  python,
   requirements-parser,
   rustc,
   rustPlatform,
@@ -39,6 +40,8 @@ buildPythonPackage (finalAttrs: {
     rustc
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     click
     colorama
