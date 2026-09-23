From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aiormq: add pyprojectVersionPatchHook
Date: Wed, 23 Sep 2026 08:35:25 +0000
Message-ID: <566115.patch.97645ecc8766@nixpkgs.nixlore.dev>
In-Reply-To: <566115@nixpkgs.nixlore.dev>
References: <566115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566115/commits/97645ecc87660b341a44c86d70f130965d081cae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiormq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index 31e7a30b6fa2..189c07b708a7 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pamqp,
   uv-build,
+  pyprojectVersionPatchHook,
   yarl,
 }:
 
@@ -28,6 +29,8 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     pamqp
     yarl
