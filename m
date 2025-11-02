From: "Vasilis Manetas" <vasilis.manetas@fh-erfurt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wheelwizard: add update script
Date: Sun, 02 Nov 2025 19:53:41 +0000
Message-ID: <457890.patch.77714927496a@nixpkgs.nixlore.dev>
In-Reply-To: <457890@nixpkgs.nixlore.dev>
References: <457890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457890/commits/77714927496ac249d5ff19e39775f79fa25cd477
X-GitHub-Login: DerHalbGrieche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index c006e4a5d742..633344d45f7f 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -7,8 +7,10 @@
   makeDesktopItem,
   makeWrapper,
   avalonia,
-  #Runtime dependencies
+  # Runtime dependencies
   libglvnd,
+  # passthru
+  nix-update-script,
 }:
 buildDotnetModule rec {
   pname = "wheelwizard";
@@ -70,6 +72,8 @@ buildDotnetModule rec {
     categories = [ "Game" ];
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "WheelWizard, Retro Rewind Launcher";
     homepage = "https://github.com/TeamWheelWizard/WheelWizard";
