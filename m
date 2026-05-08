From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] pika-backup: 0.7.6 -> 0.8.2
Date: Fri, 08 May 2026 06:29:22 +0000
Message-ID: <517946.patch.4525a6f2e82b@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946/commits/4525a6f2e82bf8899cde6ffb5482b7f653431f50
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/pika-backup/-/compare/0.7.6...0.8.2

Changelog: https://gitlab.gnome.org/World/pika-backup/-/blob/0.8.2/CHANGELOG.md
---
 pkgs/by-name/pi/pika-backup/borg-path.patch | 10 +++++-----
 pkgs/by-name/pi/pika-backup/package.nix     |  8 +++++---
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pi/pika-backup/borg-path.patch b/pkgs/by-name/pi/pika-backup/borg-path.patch
index dc5d417d1480..29f850dd5142 100644
--- a/pkgs/by-name/pi/pika-backup/borg-path.patch
+++ b/pkgs/by-name/pi/pika-backup/borg-path.patch
@@ -1,8 +1,8 @@
-diff --git a/src/borg/process.rs b/src/borg/process.rs
-index 9af8da7..85bcbf8 100644
---- a/src/borg/process.rs
-+++ b/src/borg/process.rs
-@@ -278,7 +278,7 @@ impl BorgCall {
+diff --git a/pika-backup-common/src/borg/process.rs b/pika-backup-common/src/borg/process.rs
+index eb97eef9..5e8fad65 100644
+--- a/pika-backup-common/src/borg/process.rs
++++ b/pika-backup-common/src/borg/process.rs
+@@ -284,7 +284,7 @@ impl BorgCall {
      }
  
      pub(super) fn command(&self) -> Result<(async_process::Command, UnixStream)> {
diff --git a/pkgs/by-name/pi/pika-backup/package.nix b/pkgs/by-name/pi/pika-backup/package.nix
index 097f4c2bf48b..597a469d1a10 100644
--- a/pkgs/by-name/pi/pika-backup/package.nix
+++ b/pkgs/by-name/pi/pika-backup/package.nix
@@ -18,24 +18,25 @@
   gtk4,
   libadwaita,
   libsecret,
+  openssl,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pika-backup";
-  version = "0.7.6";
+  version = "0.8.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "pika-backup";
     tag = version;
-    hash = "sha256-tWTINRYCAhPV2srZWIYJeH4NAQIv/ED0bBdeKKgkC78=";
+    hash = "sha256-02ChjIXjTos3jm6UR37tFWhRlUvyh/1r6zLsd6fQsyc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-Ut7dFhm67tcpELZzQPwyIs9/3YNHofi2VF9RxQCD7qo=";
+    hash = "sha256-e6hep/aTpC5HDI/UoSJONGZRP3rjA2eVh9G4DE3HJpE=";
   };
 
   patches = [
@@ -66,6 +67,7 @@ stdenv.mkDerivation rec {
     gtk4
     libadwaita
     libsecret
+    openssl
   ];
 
   passthru = {
