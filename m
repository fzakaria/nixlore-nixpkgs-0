From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pika-backup: fix build
Date: Mon, 26 Jan 2026 21:58:14 +0000
Message-ID: <484174.patch.87007bb25bce@nixpkgs.nixlore.dev>
In-Reply-To: <484174@nixpkgs.nixlore.dev>
References: <484174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484174/commits/87007bb25bce79f9683bca4a37bcf0dad2d62334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pika-backup/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/pika-backup/package.nix b/pkgs/by-name/pi/pika-backup/package.nix
index 6514686055d0..984f02a1b300 100644
--- a/pkgs/by-name/pi/pika-backup/package.nix
+++ b/pkgs/by-name/pi/pika-backup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   rustPlatform,
   replaceVars,
   cargo,
@@ -39,6 +40,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # https://gitlab.gnome.org/World/pika-backup/-/issues/643
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/World/pika-backup/-/commit/842d93d65a342985bf6d7d8cacd5b38ea508df2e.patch";
+      hash = "sha256-HtGuEi8ghiMwzBEsvo/DTfVAExgmHpd0xp5bpWRn9Fs=";
+    })
     (replaceVars ./borg-path.patch {
       borg = lib.getExe borgbackup;
     })
