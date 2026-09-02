From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calamares-nixos-extensions: remove redundant wireplumber default
Date: Wed, 02 Sep 2026 07:59:25 +0000
Message-ID: <559035.patch.c9a497c464a1@nixpkgs.nixlore.dev>
In-Reply-To: <559035@nixpkgs.nixlore.dev>
References: <559035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559035/commits/c9a497c464a119b6ba9a6ec2be4c771826275cf0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.pipewire.wireplumber.enable = true` is already the default if
`services.pipewire.enable` is true. Commenting it out would suggest that
it isn't.

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
(cherry picked from commit 547b9992cd48a6034dc1a57abe85c713194686e9)
---
 .../ca/calamares-nixos-extensions/src/modules/nixos/main.py    | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index bff0df9b76c3..3d1dd51c3e47 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -259,9 +259,6 @@ cfgmisc = """\
     pulse.enable = true;
     # If you want to use JACK applications, uncomment this
     #jack.enable = true;
-
-    # Use the WirePlumber session manager
-    #wireplumber.enable = true;
   };
 
   # Enable touchpad support (enabled default in most desktopManager).
