From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.strawberry-graphql: fix version metadata
Date: Tue, 14 Jul 2026 15:39:14 +0000
Message-ID: <541843.patch.e6891530cb0c@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/e6891530cb0c06c3364f6f04878d67a829f6925f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-graphql/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 0b6a166da5bb..3bb60345bee4 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -23,6 +23,7 @@
   pydantic,
   pygments,
   pyinstrument,
+  pyprojectVersionPatchHook,
   pytest-aiohttp,
   pytest-asyncio,
   pytest-django,
@@ -62,6 +63,8 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "--emoji" ""
   '';
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ uv-build ];
 
   dependencies = [
