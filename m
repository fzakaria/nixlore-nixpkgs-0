From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: add polkit support
Date: Tue, 21 Jul 2026 20:36:34 +0000
Message-ID: <544333.patch.43e45601c197@nixpkgs.nixlore.dev>
In-Reply-To: <544333@nixpkgs.nixlore.dev>
References: <544333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544333/commits/43e45601c19708944a73f0a37aa9aa6f09875b5f
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BRLTTY enables Polkit support by default (--enable-polkit), but detects it
solely via `pkg-config --exists polkit-gobject-1`. Since polkit was not in
buildInputs, detection silently failed and BRLTTY was built without it, while
still installing its Polkit policy (org.a11y.brlapi.policy).

Without Polkit support, BrlAPI clients such as Orca cannot authorize against
BRLTTY, so a braille display is unusable from the desktop.

Polkit is Linux-only, so this follows the existing alsaSupport/systemdSupport
pattern and gates on lib.meta.availableOn. The configure flag is passed
explicitly rather than relying on pkg-config detection, so the feature can no
longer be dropped silently.

Fixes #540757

Assisted-by: Claude Code (Claude Opus 4.8, claude-opus-4-8)
---
 pkgs/by-name/br/brltty/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index 58e67756ba8f..a66caaf297d9 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -7,6 +7,8 @@
   bluez,
   tcl,
   acl,
+  polkitSupport ? lib.meta.availableOn stdenv.hostPlatform polkit,
+  polkit,
   kmod,
   coreutils,
   shadow,
@@ -42,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     tcl # For TCL bindings
   ]
   ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional polkitSupport polkit
   ++ lib.optional systemdSupport systemdMinimal;
 
   doInstallCheck = true;
@@ -76,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-writable-directory=/run/brltty"
     "--with-updatable-directory=/var/lib/brltty"
     "--with-api-socket-path=/var/lib/BrlAPI"
+    (lib.enableFeature polkitSupport "polkit")
   ];
   installFlags = [
     "install-systemd"
