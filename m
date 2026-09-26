From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/51] paperclip: set strict derivation attributes
Date: Sat, 26 Sep 2026 21:00:29 +0000
Message-ID: <567242.patch.77bfc23e2a6d@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/77bfc23e2a6d343e0bf213517a21ae50e6355407
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable strict dependency separation and structured attrs for the exposed package and its underlying build layers.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 pkgs/by-name/pa/paperclip/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 9bc17d2b9c3c..23ab43a2785a 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -51,6 +51,8 @@ let
   runner = rustPlatform.buildRustPackage {
     pname = "paperclip-runnerd";
     inherit version;
+    strictDeps = true;
+    __structuredAttrs = true;
     src = "${src}/packages/paperclip-runner";
     cargoRoot = "runner";
     buildAndTestSubdir = "runner";
@@ -79,6 +81,7 @@ let
     pname = "paperclip";
     inherit version src;
     strictDeps = true;
+    __structuredAttrs = true;
     nativeBuildInputs = [
       nodejs
       pnpm_10
@@ -177,6 +180,8 @@ let
       {
         pname = "paperclip";
         inherit version;
+        strictDeps = true;
+        __structuredAttrs = true;
         inherit (unwrapped) meta;
         passthru.unwrapped = unwrapped;
         dontFixup = true;
@@ -213,6 +218,8 @@ runCommand "paperclip-${version}"
   {
     pname = "paperclip";
     inherit version;
+    strictDeps = true;
+    __structuredAttrs = true;
     inherit (runtime) meta;
     nativeBuildInputs = [ makeWrapper ];
     passthru = {
