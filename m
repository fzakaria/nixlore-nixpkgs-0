From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.aio-pika: add pyprojectVersionPatchHook
Date: Wed, 23 Sep 2026 08:35:27 +0000
Message-ID: <566115.patch.d049d0498d18@nixpkgs.nixlore.dev>
In-Reply-To: <566115@nixpkgs.nixlore.dev>
References: <566115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566115/commits/d049d0498d18cc5c38bfb8bb7142203825b74966
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 49270719d255..6de303638c95 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -3,6 +3,7 @@
   aiormq,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
   uv-build,
   yarl,
 }:
@@ -28,6 +29,8 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiormq
     yarl
