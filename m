From: "theeasternfurry" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: add updateScript
Date: Mon, 13 Oct 2025 02:39:17 +0000
Message-ID: <451530.patch.77c864c8bf1d@nixpkgs.nixlore.dev>
In-Reply-To: <451530@nixpkgs.nixlore.dev>
References: <451530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451530/commits/77c864c8bf1d2708719620ea702171548b9d866f
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 536e668f3612..53dc51288d81 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -9,6 +9,7 @@
   libGL,
   libpulseaudio,
   libXxf86vm,
+  nix-update-script,
 }:
 let
   version = "4.18.4";
@@ -66,6 +67,8 @@ stdenv.mkDerivation rec {
 
   desktopItems = [ desktopItem ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Open-source Android/Desktop remake of Civ V";
     mainProgram = "unciv";
