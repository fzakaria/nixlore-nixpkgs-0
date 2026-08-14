From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calamares-nixos-extensions: remove redundant wireplumber default
Date: Fri, 14 Aug 2026 21:34:42 +0000
Message-ID: <552797.patch.547b9992cd48@nixpkgs.nixlore.dev>
In-Reply-To: <552797@nixpkgs.nixlore.dev>
References: <552797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552797/commits/547b9992cd48a6034dc1a57abe85c713194686e9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.pipewire.wireplumber.enable = true` is already the default if
`services.pipewire.enable` is true. Commenting it out would suggest that
it isn't.

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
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
