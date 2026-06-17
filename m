From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.diskcache-stubs: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:51:45 +0000
Message-ID: <532778.patch.38911fbe61b3@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/38911fbe61b33cb8fb57a36355550cc10251a6a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diskcache-stubs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/diskcache-stubs/default.nix b/pkgs/development/python-modules/diskcache-stubs/default.nix
index c4d07ea702e1..b976d1c39bc6 100644
--- a/pkgs/development/python-modules/diskcache-stubs/default.nix
+++ b/pkgs/development/python-modules/diskcache-stubs/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pyprojectVersionPatchHook,
   typing-extensions,
 }:
 
@@ -20,6 +21,10 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [ typing-extensions ];
 
   pythonImportsCheck = [ "diskcache-stubs" ];
