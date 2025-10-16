From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wayland-bongocat: fix missing `bash` input
Date: Thu, 16 Oct 2025 20:43:31 +0000
Message-ID: <452723.patch.8fd7ee2e5568@nixpkgs.nixlore.dev>
In-Reply-To: <452723@nixpkgs.nixlore.dev>
References: <452723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452723/commits/8fd7ee2e556846f2f47fdfe0c389d55214c8d0dc
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this, `bongocat-find-devices` errors:

> /usr/bin/bash: bad interpreter
---
 pkgs/by-name/wa/wayland-bongocat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
index da5455bd2fed..6d2c06b1e21d 100644
--- a/pkgs/by-name/wa/wayland-bongocat/package.nix
+++ b/pkgs/by-name/wa/wayland-bongocat/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bash,
   fetchFromGitHub,
   pkg-config,
   wayland,
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
   buildInputs = [
+    bash
     wayland
     wayland-protocols
   ];
