From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-app: build with patchelfUnstable to fix startup crash
Date: Wed, 11 Nov 2026 00:20:05 +0000
Message-ID: <586495.patch.4d48c11fb55c@nixpkgs.nixlore.dev>
In-Reply-To: <586495@nixpkgs.nixlore.dev>
References: <586495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586495/commits/4d48c11fb55cb0ceb4905f26a506e3a9eacdddfd
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 2d993fdbf304..39f933d432bf 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -5,6 +5,7 @@
   dpkg,
   undmg,
   autoPatchelfHook,
+  patchelfUnstable,
   wrapGAppsHook3,
   alsa-lib,
   gtk3,
@@ -51,6 +52,7 @@ stdenv.mkDerivation {
     lib.optionals stdenv.hostPlatform.isLinux [
       dpkg
       autoPatchelfHook
+      patchelfUnstable
       wrapGAppsHook3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
