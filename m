From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchit: use callPackage-style finalAttrs and clean up meta
Date: Sun, 05 Oct 2025 00:15:56 +0000
Message-ID: <448692.patch.dcfe1b3e415b@nixpkgs.nixlore.dev>
In-Reply-To: <448692@nixpkgs.nixlore.dev>
References: <448692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448692/commits/dcfe1b3e415bdd8cac7588188af7444984ce7fde
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch buildGoModule from `rec` to `finalAttrs` form
- use `tag`/`hash` instead of `rev`/`sha256`
- drop `with lib;` in meta, qualify licenses/platforms explicitly
- changelog now references v${finalAttrs.version}
- ran nix-build -A fetchit --check
---
 pkgs/by-name/fe/fetchit/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fe/fetchit/package.nix b/pkgs/by-name/fe/fetchit/package.nix
index 752acf9cc877..44147910ae3f 100644
--- a/pkgs/by-name/fe/fetchit/package.nix
+++ b/pkgs/by-name/fe/fetchit/package.nix
@@ -8,15 +8,15 @@
   pkg-config,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "fetchit";
   version = "0.0.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "fetchit";
-    rev = "v${version}";
-    sha256 = "sha256-hxS/+/fbYOpMJ5VfvvG5l7wWKBUUR22rYn9X79DzUUk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hxS/+/fbYOpMJ5VfvvG5l7wWKBUUR22rYn9X79DzUUk=";
   };
 
   vendorHash = "sha256-SyPd8P9s8R2YbGEPqFeztF98W1QyGSBumtirSdpm8VI=";
@@ -66,7 +66,7 @@ buildGoModule rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Tool to manage the life cycle and configuration of Podman containers";
     mainProgram = "fetchit";
     longDescription = ''
@@ -79,9 +79,9 @@ buildGoModule rec {
       the containers running on the host.
     '';
     homepage = "https://fetchit.readthedocs.io";
-    changelog = "https://github.com/containers/fetchit/releases/tag/${src.rev}";
-    license = licenses.agpl3Plus;
+    changelog = "https://github.com/containers/fetchit/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ guylamar2006 ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
