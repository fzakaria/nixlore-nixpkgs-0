From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-awesome-nav: fix build
Date: Thu, 23 Jul 2026 03:57:16 +0000
Message-ID: <544759.patch.4118577436dd@nixpkgs.nixlore.dev>
In-Reply-To: <544759@nixpkgs.nixlore.dev>
References: <544759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544759/commits/4118577436ddbf364af610a9473a9e4a66f44e0f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/build/338761733/nixlog/1
> Use the pyprojectVersionPatchHook
---
 .../python-modules/mkdocs-awesome-nav/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
index 035de58d6efb..b31ee7c5e869 100644
--- a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
+++ b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
@@ -3,6 +3,7 @@
   gitMinimal,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
   flit-core,
   mkdocs,
   mkdocs-exclude,
@@ -25,6 +26,10 @@ buildPythonPackage rec {
     hash = "sha256-guv+c4QwaATYEZ6XcWVZaOcZ7U9oLsW+RdWBtB1Xrnc=";
   };
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [ flit-core ];
 
   dependencies = [
