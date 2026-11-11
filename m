From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gnome-keyring: enable tests
Date: Wed, 11 Nov 2026 13:00:26 +0000
Message-ID: <586703.patch.7659918c1284@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703/commits/7659918c12846f463fc20a0cfe77a732b66caaf0
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flakiness reports that disabled the tests concern 48.beta and
earlier (https://github.com/NixOS/nixpkgs/issues/55293,
https://github.com/NixOS/nixpkgs/issues/51121). Drop python3 from
nativeCheckInputs; no test uses it.

Exclude the import test. It races its own teardown: a GTask worker
drops the last GckSession reference after C_Finalize, and gck's
warning about the failed close aborts the test. It failed once on
aarch64-linux in a nixpkgs-review run and in 272 of 1280 parallel runs
on a loaded x86_64-linux host. The other 61 tests passed in both
aarch64-linux builds of that run and in ten consecutive x86_64-linux
builds.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-keyring/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 22bf192de919..0a794abac7b5 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -8,7 +8,6 @@
   dbus,
   libgcrypt,
   pam,
-  python3,
   glib,
   libxslt,
   gettext,
@@ -59,10 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     p11-kit
   ];
 
-  nativeCheckInputs = [
-    dbus
-    python3
-  ];
+  nativeCheckInputs = [ dbus ];
 
   mesonFlags = [
     # installation directories
@@ -72,20 +68,17 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemd=disabled"
   ];
 
-  # Tends to fail non-deterministically.
-  # - https://github.com/NixOS/nixpkgs/issues/55293
-  # - https://github.com/NixOS/nixpkgs/issues/51121
-  # - At least “gnome-keyring:gkm::xdg-store / xdg-trust” is still flaky on 48.beta.
-  doCheck = false;
+  doCheck = true;
   strictDeps = true;
 
   checkPhase = ''
     runHook preCheck
 
     export HOME=$(mktemp -d)
+    # The import test races its own teardown and aborts under load.
     dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --print-errorlogs
+      meson test --print-errorlogs --exclude gnome-keyring:import
 
     runHook postCheck
   '';
