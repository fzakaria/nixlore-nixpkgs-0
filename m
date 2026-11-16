From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] stdenv/darwin: remove unneeded packages from the bootstrap
Date: Mon, 16 Nov 2026 08:24:36 +0000
Message-ID: <588926.patch.f93dc0abfe9e@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/f93dc0abfe9e0207175a27f188dd8e3a01a924fb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are only built with Python. They aren’t used by anything else.
Removing them from the bootstrap means they can be updated without
requiring a full bootstrap and rebuild of Darwin.

Dropped packages:
- expat
- gdbm
- mailcap
- mpdecimal
- re2c
---
 pkgs/stdenv/darwin/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 80a4e9217a73..9eb4dcac930e 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -567,7 +567,10 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # the bootstrap. Remove this once that’s fixed.
         meson = super.meson.overrideAttrs { doInstallCheck = false; };
 
-        ninja = super.ninja.override { buildDocs = false; };
+        ninja = super.ninja.override {
+          buildDocs = false;
+          re2c = null; # Not needed to build Ninja.
+        };
 
         # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
         # libresolv is normally propagated by the SDK, but propagation is disabled early in the bootstrap.
@@ -592,8 +595,15 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         python3-bootstrap = super.python3.override {
           self = self.python3-bootstrap;
           pythonAttr = "python3-bootstrap";
-          zstd = null; # Avoid infinite recursion due to zstd depending on libiconv, which depends on Python via Meson.
           enableLTO = false;
+          # Avoid including deps that aren’t needed and aren’t already built in the bootstrap.
+          withExpat = false;
+          withGdbm = false;
+          withMpdecimal = false;
+          withZstd = false;
+          # These features aren’t needed. Omitting them further reduces the number of paths built in the bootstrap.
+          includeSiteCustomize = false;
+          mimetypesSupport = false;
         };
 
         scons = super.scons.override { python3Packages = self.python3.pkgs; };
