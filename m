From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/51] paperclip: update to shutdown-settlement candidate
Date: Sat, 26 Sep 2026 21:00:59 +0000
Message-ID: <567242.patch.3a2c68e5bba9@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/3a2c68e5bba912145d637bd67ca591e41866f190
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin 230bae818bc55600e90400e01f4fbe6295f47944 to repair the live gateway drain found by hosted VM run 37077185129. The prior raw report built Paperclip but failed controller-restart cancellation; workflow success was not VM qualification. Source pnpm and Cargo locks remain byte-identical to the previously tested candidate, with unchanged package lock normalization. Source hash, package/VM evaluation, nixfmt and diff checks pass; rerun hosted package plus nixosTests.paperclip before qualification.
---
 pkgs/by-name/pa/paperclip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index fb5d39e30310..3a2ef946be65 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -28,13 +28,13 @@
   wget,
 }:
 let
-  version = "0.3.1-unstable-2026-10-02";
+  version = "0.3.1-unstable-2026-10-03";
   # Draft packaging source. Replace with a paperclipai release before merging.
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "24f90e874754eb2f23692c0f161a6ba2d98848ed";
-    hash = "sha256-UyebY2qfy6vhT1B9msonvYweu7seXaG3b6eSDfzjuNM=";
+    rev = "230bae818bc55600e90400e01f4fbe6295f47944";
+    hash = "sha256-UwYfTFrEz73pKZo+EJJjXyX2JB83Akv7uM9yeVToQaQ=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
