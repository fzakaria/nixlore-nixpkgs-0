From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioq3-scion: 0-unstable-2024-12-14 -> 0-unstable-2026-08-17
Date: Wed, 21 Oct 2026 17:55:38 +0000
Message-ID: <576936.patch.548766cecaa0@nixpkgs.nixlore.dev>
In-Reply-To: <576936@nixpkgs.nixlore.dev>
References: <576936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576936/commits/548766cecaa0c8a40ef349441626acf2839156ab
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ioquake3 switched to CMake in 0-unstable-2026-07-19, which broke this
override, as the fork's main branch still uses the old Makefile build.
Follow the fork's dev branch, which merged that exact ioquake3 revision
and integrates SCION and libsodium into the CMake build, and make the
update script track it too.

The -std=gnu17 workaround is no longer needed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/io/ioq3-scion/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/io/ioq3-scion/package.nix b/pkgs/by-name/io/ioq3-scion/package.nix
index 995e945279fe..d25755904a09 100644
--- a/pkgs/by-name/io/ioq3-scion/package.nix
+++ b/pkgs/by-name/io/ioq3-scion/package.nix
@@ -3,11 +3,12 @@
   fetchFromGitHub,
   pan-bindings,
   libsodium,
+  nix-update-script,
   lib,
 }:
 ioquake3.overrideAttrs (old: {
   pname = "ioq3-scion";
-  version = "0-unstable-2024-12-14";
+  version = "0-unstable-2026-08-17";
   buildInputs = old.buildInputs ++ [
     pan-bindings
     libsodium
@@ -15,11 +16,13 @@ ioquake3.overrideAttrs (old: {
   src = fetchFromGitHub {
     owner = "lschulz";
     repo = "ioq3-scion";
-    rev = "a21c257b9ad1d897f6c31883511c3f422317aa0a";
-    hash = "sha256-CBy3Av/mkFojXr0tAXPRWKwLeQJPebazXQ4wzKEmx0I=";
+    rev = "698e6719662c81ab294c77e9e29f99f69be0b313";
+    hash = "sha256-uCK0zp0rPuVQr6ovJle5XfbC5an5n41R713lQUx3l40=";
+  };
+  # follow the dev branch, main still uses the old Makefile build
+  passthru = old.passthru // {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch=dev" ]; };
   };
-  # gcc15
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
   meta = {
     description = "ioquake3 with support for path aware networking";
     homepage = "https://github.com/lschulz/ioq3-scion";
