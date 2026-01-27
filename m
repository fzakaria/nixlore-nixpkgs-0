From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-mpris: apply https://github.com/natsukagami/mpd-mpris/pull/76
Date: Tue, 27 Jan 2026 02:37:56 +0000
Message-ID: <484263.patch.8d76e4c7cac4@nixpkgs.nixlore.dev>
In-Reply-To: <484263@nixpkgs.nixlore.dev>
References: <484263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484263/commits/8d76e4c7cac46764431d96eab61f4f4cba591689
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a difficult-to-diagnose bug where mpd skips the last
half-second or so of every track.
---
 pkgs/by-name/mp/mpd-mpris/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
index b1bc34480ba3..edaabd5af9e7 100644
--- a/pkgs/by-name/mp/mpd-mpris/package.nix
+++ b/pkgs/by-name/mp/mpd-mpris/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildGoModule (finalAttrs: {
@@ -19,6 +20,13 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/mpd-mpris" ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/natsukagami/mpd-mpris/commit/1591f15548aed0f9741d723f24fb505cb24fafe8.patch";
+      hash = "sha256-6ZqR4woKiIjwLxyafmidTM8eBXtvBzKNXZvtS1+KKKI=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace services/mpd-mpris.service --replace-fail "ExecStart=" "ExecStart=$out/bin/"
   '';
