From: "Mudb0y" <stasprzecinek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca: add at-spi2-core to pythonPath
Date: Thu, 13 Aug 2026 20:22:50 +0000
Message-ID: <552409.patch.0decd5c10a57@nixpkgs.nixlore.dev>
In-Reply-To: <552409@nixpkgs.nixlore.dev>
References: <552409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552409/commits/0decd5c10a570053c5691ccb25573534073e8c48
X-GitHub-Login: Mudb0y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at-spi2-core installs gi/overrides/Atspi.py, a PyGObject override giving
Atspi.Accessible a __hash__ and __eq__ derived from the accessible's bus
name and object path. Without it both fall back to GObject pointer
identity, so two wrappers for the same accessible compare unequal and the
hash-keyed caches in generator.py key on an unstable value. The visible
symptom is tables and tree views announcing the wrong row.

at-spi2-core was only in buildInputs, which supplies the typelib but never
puts its site-packages on Orca's sys.path. Distros with a shared
site-packages pick the override up automatically.

Orca 51 fails to build without it: meson checks that
Atspi.Accessible.__hash__ comes from gi.overrides.Atspi (upstream commit
15145c3ba, "Fail at configure when AT-SPI Python overrides are missing").

Assisted-by: Claude Code with claude-opus-5
---
 pkgs/by-name/or/orca/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 18619dbcbd97..63f551b9bbe1 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -68,7 +68,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gobject-introspection
   ];
 
-  pythonPath = with python3.pkgs; [
+  pythonPath = [
+    # Provides gi/overrides/Atspi.py, without which Atspi.Accessible falls back
+    # to GObject pointer identity and Orca misidentifies accessibles.
+    at-spi2-core
+  ]
+  ++ (with python3.pkgs; [
     dasbus
     pygobject3
     dbus-python
@@ -79,7 +84,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     speechd-minimal
     gst-python
     setproctitle
-  ];
+  ]);
 
   strictDeps = false;
 
