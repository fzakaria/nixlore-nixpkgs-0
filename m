From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buffybox: fix fhs path
Date: Wed, 04 Nov 2026 23:04:05 +0000
Message-ID: <583367.patch.88e75f31ca24@nixpkgs.nixlore.dev>
In-Reply-To: <583367@nixpkgs.nixlore.dev>
References: <583367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583367/commits/88e75f31ca2476339f66baafd8b857a72a982898
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buffybox/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/buffybox/package.nix b/pkgs/by-name/bu/buffybox/package.nix
index 5da80e2e466f..1e94070602b7 100644
--- a/pkgs/by-name/bu/buffybox/package.nix
+++ b/pkgs/by-name/bu/buffybox/package.nix
@@ -12,6 +12,7 @@
   scdoc,
   stdenv,
   gitUpdater,
+  procps,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -68,6 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postPatch = ''
+    substituteInPlace buffyboard/getty-buffyboard.conf \
+      --replace-fail "/usr/bin/kill" "${lib.getExe' procps "kill"}"
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
