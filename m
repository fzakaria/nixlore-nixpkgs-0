From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pika-backup: 0.7.5 -> 0.7.6
Date: Mon, 09 Mar 2026 04:50:59 +0000
Message-ID: <498122.patch.6740ec28f03c@nixpkgs.nixlore.dev>
In-Reply-To: <498122@nixpkgs.nixlore.dev>
References: <498122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498122/commits/6740ec28f03cf6a3e5b4ad867f3e9dcb44bb6f0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/pika-backup/-/compare/v0.7.5...0.7.6

Changelog: https://gitlab.gnome.org/World/pika-backup/-/blob/0.7.6/CHANGELOG.md
---
 pkgs/by-name/pi/pika-backup/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pi/pika-backup/package.nix b/pkgs/by-name/pi/pika-backup/package.nix
index 984f02a1b300..097f4c2bf48b 100644
--- a/pkgs/by-name/pi/pika-backup/package.nix
+++ b/pkgs/by-name/pi/pika-backup/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   rustPlatform,
   replaceVars,
   cargo,
@@ -24,27 +23,22 @@
 
 stdenv.mkDerivation rec {
   pname = "pika-backup";
-  version = "0.7.5";
+  version = "0.7.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "pika-backup";
-    tag = "v${version}";
-    hash = "sha256-J5EsCanKEczPXw8QsNlp3mxh0MyJyJ+WulaZJ+c6hBA=";
+    tag = version;
+    hash = "sha256-tWTINRYCAhPV2srZWIYJeH4NAQIv/ED0bBdeKKgkC78=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-JjqtThxjMb+HDdPt50X7yXDxqouQliSlNvT14roZLYk=";
+    hash = "sha256-Ut7dFhm67tcpELZzQPwyIs9/3YNHofi2VF9RxQCD7qo=";
   };
 
   patches = [
-    # https://gitlab.gnome.org/World/pika-backup/-/issues/643
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/World/pika-backup/-/commit/842d93d65a342985bf6d7d8cacd5b38ea508df2e.patch";
-      hash = "sha256-HtGuEi8ghiMwzBEsvo/DTfVAExgmHpd0xp5bpWRn9Fs=";
-    })
     (replaceVars ./borg-path.patch {
       borg = lib.getExe borgbackup;
     })
