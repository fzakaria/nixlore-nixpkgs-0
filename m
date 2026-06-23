From: "Ken Tobias" <634380+l1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retch: fix nixfmt formatting and add __structuredAttrs
Date: Tue, 23 Jun 2026 22:34:38 +0000
Message-ID: <534754.patch.2d0dda53bacf@nixpkgs.nixlore.dev>
In-Reply-To: <534754@nixpkgs.nixlore.dev>
References: <534754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534754/commits/2d0dda53bacf7126dfa7296e3b584d4ef3cd24e7
X-GitHub-Login: l1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Apply nixfmt-canonical function-arg style (trailing commas, 2-space indent)
- Replace empty `with maintainers; [ ]` with plain `[ ]`
- Add `__structuredAttrs = true` (NPV-166)
- Expand `with lib;` in meta to explicit `lib.*` references

Assisted-By: Claude Sonnet 4.6
---
 pkgs/by-name/re/retch/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/retch/package.nix b/pkgs/by-name/re/retch/package.nix
index 17281a57d610..0ecc145335e7 100644
--- a/pkgs/by-name/re/retch/package.nix
+++ b/pkgs/by-name/re/retch/package.nix
@@ -1,12 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, installShellFiles
-, mandown
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  mandown,
 }:
 
 rustPlatform.buildRustPackage rec {
+  __structuredAttrs = true;
+
   pname = "retch";
   version = "0.3.22";
 
@@ -42,12 +45,12 @@ rustPlatform.buildRustPackage rec {
       --fish <($out/bin/retch --completions fish)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A fast, feature-rich system information fetcher written in Rust";
     homepage = "https://github.com/l1a/retch";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
     mainProgram = "retch";
-    platforms = platforms.unix ++ platforms.windows;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }
