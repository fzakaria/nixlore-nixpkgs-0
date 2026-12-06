From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/53] python3Packages.tiktoken: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:38:00 +0000
Message-ID: <598188.patch.7924ff86e52e@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/7924ff86e52ea279656ed5e9bce24d58259284ac
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a Cargo.lock, so the vendored one has to be
regenerated on every update. nix-update can only do that for
importCargoLock, so switch from fetchCargoVendor to it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/tiktoken/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
index 48906d7b79cc..f67dbed7d7db 100644
--- a/pkgs/development/python-modules/tiktoken/default.nix
+++ b/pkgs/development/python-modules/tiktoken/default.nix
@@ -12,6 +12,7 @@
   requests,
   regex,
   blobfile,
+  nix-update-script,
 }:
 let
   pname = "tiktoken";
@@ -38,15 +39,8 @@ buildPythonPackage {
     setuptools-rust
   ];
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
-      pname
-      version
-      src
-      postPatch
-      ;
-    hash = "sha256-daIKasW/lwYwIqMs3KvCDJWAoMn1CkPRpNqhl1jKpYY=";
-  };
+  # The sdist does not ship a Cargo.lock
+  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
@@ -68,6 +62,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "tiktoken" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Fast BPE tokeniser for use with OpenAI's models";
     homepage = "https://github.com/openai/tiktoken";
