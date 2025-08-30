From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: 2.8.3 -> 2.8.4
Date: Sat, 30 Aug 2025 10:20:17 +0000
Message-ID: <438573.patch.1a9dfde2e5ed@nixpkgs.nixlore.dev>
In-Reply-To: <438573@nixpkgs.nixlore.dev>
References: <438573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438573/commits/1a9dfde2e5edd0874a325e94067d647a2804680e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/networkupstools/nut/blob/v2.8.4/NEWS.adoc#release-notes-for-nut-284---whats-new-since-283

Add two configure flags that are now needed for a working build/install.
(I tried adding all build deps for docs/changelog generation, but it
still failed.)
---
 pkgs/by-name/nu/nut/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index fc42f5adcafd..f9f7441c6331 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -49,11 +49,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "nut";
-  version = "2.8.3";
+  version = "2.8.4";
 
   src = fetchurl {
     url = "https://networkupstools.org/source/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-1soX8LOQA7rHZJ6xerSnE+TV/KqP0a7cooNX1Z3wle0=";
+    sha256 = "sha256-ATC6gup58Euk80xSSahZQ5d+/ZhO199q7BpRjVo1lPg=";
   };
 
   patches = [
@@ -98,9 +98,11 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
   configureFlags = [
+    "--enable-docs-changelog=no" # TODO: add required build deps
     "--with-all"
     "--with-ssl"
     "--without-powerman" # Until we have it ...
+    "--with-pynut=app" # avoid attempts to install python modules to python store path
     "--with-systemdsystempresetdir=$(out)/lib/systemd/system-preset"
     "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
     "--with-systemdshutdowndir=$(out)/lib/systemd/system-shutdown"
