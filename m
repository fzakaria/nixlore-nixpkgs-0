From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiormq: 6.9.2 -> 7.0.0
Date: Sun, 30 Aug 2026 10:32:25 +0000
Message-ID: <557968.patch.0dd38bd976f1@nixpkgs.nixlore.dev>
In-Reply-To: <557968@nixpkgs.nixlore.dev>
References: <557968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557968/commits/0dd38bd976f1057d7b1353bb16cfefa786b19793
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous bump to 9.6.4 (4cd94659826a) picked up a tag whose
pyproject.toml still has version = "6.9.2" hardcoded (the tag was
never published to PyPI and looks like a typo'd/mistaken release; see
https://github.com/mosquito/aiormq/issues/229). This meant the
derivation's version attribute and the built wheel's own metadata
disagreed, and the build has been failing pythonMetadataCheckPhase
ever since.

6.9.3 and 6.9.4 have the same problem (still say 6.9.2 internally).
7.0.0 is the next tag where the internal version was actually bumped
to match, so move there instead.

pythonRelaxDeps for pamqp is no longer needed: 7.0.0 pins
pamqp>=4,<5, which nixpkgs' current pamqp (4.0.1) already satisfies.

aio-pika pins aiormq<7,>=6.8, so it needs a matching bump; see the
follow-up commit.

Assisted-by: Claude Code (Sonnet 5)
---
 pkgs/development/python-modules/aiormq/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index 189c07b708a7..2d199b3322af 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -10,23 +10,22 @@
 
 buildPythonPackage rec {
   pname = "aiormq";
-  version = "9.6.4";
+  version = "7.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aiormq";
     tag = version;
-    hash = "sha256-GFeOwjSQ1+nxP9hgNoELoEInTmhhO0JnNeoe2qfWNcg=";
+    hash = "sha256-pSiue6DS+YvU3OS3Kyxqt/duGhZaBaDnFqP5CJZTgzk=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "uv_build>=0.10.4,<0.11.0" uv_build
+      --replace "uv_build>=0.10.4,<0.12" uv_build
   '';
 
-  pythonRelaxDeps = [ "pamqp" ];
-
   build-system = [ uv-build ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
