From: "Artem Timofeev" <39891735+atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpauth: fix runtime TLS support
Date: Sat, 19 Sep 2026 01:44:11 +0000
Message-ID: <564760.patch.c385fdaff9f5@nixpkgs.nixlore.dev>
In-Reply-To: <564760@nixpkgs.nixlore.dev>
References: <564760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564760/commits/c385fdaff9f588d75cdb578ac1817c45946337b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The embedded WebKit browser requires glib-networking's GIO TLS
backend. Add glib-networking and wrapGAppsHook3 so gpauth discovers
the module through GIO_EXTRA_MODULES instead of falling back to
GDummyTlsBackend.

Assisted-by: pi (OpenAI GPT-5 Codex)
(cherry picked from commit 56136b214f7c2902d1678672721bb3323e9d86e9)
---
 pkgs/by-name/gp/gpauth/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 05ce9fccc3dc..d4e05bee5488 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -2,10 +2,12 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
+  glib-networking,
   openssl,
   pkg-config,
   perl,
   webkitgtk_4_1,
+  wrapGAppsHook3,
   stdenv,
   nix-update-script,
 }:
@@ -29,11 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     perl
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
   ];
   buildInputs = [
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
     webkitgtk_4_1
   ];
 
