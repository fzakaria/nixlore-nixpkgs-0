From: "Eero Lehtinen" <eero@eerolehtinen.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oklch-color-picker: add X11 runtime dependencies
Date: Sat, 05 Sep 2026 22:22:40 +0000
Message-ID: <560343.patch.e49e4004efd7@nixpkgs.nixlore.dev>
In-Reply-To: <560343@nixpkgs.nixlore.dev>
References: <560343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560343/commits/e49e4004efd7addfcf8fe75bf69578c2b1f93ad7
X-GitHub-Login: eero-lehtinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary dlopens libX11 and friends when running under an X11 session,
and panics on startup without them. Only Wayland libraries were declared.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ok/oklch-color-picker/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
index 32b7d8a616d4..6d9e2bd00844 100644
--- a/pkgs/by-name/ok/oklch-color-picker/package.nix
+++ b/pkgs/by-name/ok/oklch-color-picker/package.nix
@@ -7,6 +7,11 @@
   autoPatchelfHook,
   wayland,
   libxkbcommon,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxcb,
   libGL,
   stdenv,
   makeDesktopItem,
@@ -37,6 +42,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
     libxkbcommon
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    libxcb
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
