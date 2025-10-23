From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] birdtray: add update script
Date: Thu, 23 Oct 2025 10:13:42 +0000
Message-ID: <454840.patch.26d63c2b6c2d@nixpkgs.nixlore.dev>
In-Reply-To: <454840@nixpkgs.nixlore.dev>
References: <454840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454840/commits/26d63c2b6c2da048c6558bc01e953c84a2a04a0b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdtray/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
index 17fd18702428..73cd238cd10c 100644
--- a/pkgs/by-name/bi/birdtray/package.nix
+++ b/pkgs/by-name/bi/birdtray/package.nix
@@ -6,6 +6,8 @@
   cmake,
   pkg-config,
   libsForQt5,
+
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
   qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Mail system tray notification icon for Thunderbird";
     mainProgram = "birdtray";
