From: "Alexander Wang" <alex@terrastruct.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] d2: move repository to d2lang
Date: Sun, 02 Aug 2026 03:35:20 +0000
Message-ID: <548309.patch.7302ffa7a0f4@nixpkgs.nixlore.dev>
In-Reply-To: <548309@nixpkgs.nixlore.dev>
References: <548309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548309/commits/7302ffa7a0f494bf842669dcbec5cf737ef030a7
X-GitHub-Login: alixander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the fetch owner and live repository links after the upstream GitHub organization transfer. The version, source hash, vendor hash, Go import path, and package metadata remain unchanged.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index b590b73de755..c62f798fc5c7 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
   version = "0.7.1";
 
   src = fetchFromGitHub {
-    owner = "terrastruct";
+    owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ZRAvMcJKQmvcBbT2foKDYS0gTeqOZqFu3V3iXIbfLsQ=";
@@ -62,7 +62,7 @@ buildGoModule (finalAttrs: {
   '';
 
   preCheck = ''
-    # See https://github.com/terrastruct/d2/blob/master/docs/CONTRIBUTING.md#running-tests.
+    # See https://github.com/d2lang/d2/blob/master/docs/CONTRIBUTING.md#running-tests.
     export TESTDATA_ACCEPT=1
   '';
 
@@ -75,7 +75,7 @@ buildGoModule (finalAttrs: {
     description = "Modern diagram scripting language that turns text to diagrams";
     mainProgram = "d2";
     homepage = "https://d2lang.com";
-    changelog = "https://github.com/terrastruct/d2/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/d2lang/d2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       kashw2
