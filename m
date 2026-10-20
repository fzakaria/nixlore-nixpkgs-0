From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.triggerhappy: fix build
Date: Tue, 20 Oct 2026 10:51:11 +0000
Message-ID: <576337.patch.6391c25ffbf1@nixpkgs.nixlore.dev>
In-Reply-To: <576337@nixpkgs.nixlore.dev>
References: <576337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576337/commits/6391c25ffbf1b53f69b41621d55021c5bd6162d8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triggerhappy/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/triggerhappy/package.nix b/pkgs/by-name/tr/triggerhappy/package.nix
index 4ec269791549..becd701d319c 100644
--- a/pkgs/by-name/tr/triggerhappy/package.nix
+++ b/pkgs/by-name/tr/triggerhappy/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   perl,
   systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     perl
   ];
-  buildInputs = [ systemd ];
+  buildInputs = lib.optionals systemdSupport [ systemd ];
 
   makeFlags = [
     "PREFIX=$(out)"
