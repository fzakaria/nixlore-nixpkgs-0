From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvwm3: pin autoconf at 2.69
Date: Sun, 19 Apr 2026 21:10:05 +0000
Message-ID: <511555.patch.01ab931ca80e@nixpkgs.nixlore.dev>
In-Reply-To: <511555@nixpkgs.nixlore.dev>
References: <511555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511555/commits/01ab931ca80e08e3fd6b2aeafd2de9f43ea8d99c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails (on Darwin, at least) with autoconf 2.73
---
 pkgs/by-name/fv/fvwm3/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 57e0fb1fd6a3..e066fa6306fe 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   asciidoctor,
+  autoconf269,
   autoreconfHook,
   cairo,
   fetchFromGitHub,
@@ -40,7 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-y1buTWO1vHzloh2e4EK1dkD0uQa7lIFUbNMkEe5x6Vo=";
   };
 
+  # Build fails with autoconf 2.73
   nativeBuildInputs = [
+    autoconf269
     autoreconfHook
     asciidoctor
     pkg-config
