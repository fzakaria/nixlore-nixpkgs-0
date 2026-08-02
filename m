From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioweenect: add pyprojectVersionPatchHook
Date: Sun, 02 Aug 2026 21:02:25 +0000
Message-ID: <548567.patch.b262fa8e968b@nixpkgs.nixlore.dev>
In-Reply-To: <548567@nixpkgs.nixlore.dev>
References: <548567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548567/commits/b262fa8e968bd0b1d61242c5bbc51b1983e6e8c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioweenect/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aioweenect/default.nix b/pkgs/development/python-modules/aioweenect/default.nix
index 951244f60829..436916814578 100644
--- a/pkgs/development/python-modules/aioweenect/default.nix
+++ b/pkgs/development/python-modules/aioweenect/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -31,6 +32,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [ aiohttp ];
 
   nativeCheckInputs = [
