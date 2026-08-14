From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] calamares-nixos-extensions: suggest wireplumber instead of media-session
Date: Fri, 14 Aug 2026 14:42:21 +0000
Message-ID: <552667.patch.c65a0501f07c@nixpkgs.nixlore.dev>
In-Reply-To: <552667@nixpkgs.nixlore.dev>
References: <552667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552667/commits/c65a0501f07cb720e14f40a34dac09a44988e3e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.pipewire.media-session` option was removed and wireplumber
is now the officially recommended session manager [1].

[1] https://gitlab.freedesktop.org/pipewire/media-session/-/blob/7376c167f1ad20b3968d7a5d6c395a8b698d31d8/README.md#pipewire-media-session

(cherry picked from commit c6b4612a163873d3ff8ad063e4853985298b6f9e)
---
 .../ca/calamares-nixos-extensions/src/modules/nixos/main.py  | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index b7c57c222a87..37f175676b99 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -234,9 +234,8 @@ cfgmisc = """  # Enable CUPS to print documents.
     # If you want to use JACK applications, uncomment this
     #jack.enable = true;
 
-    # use the example session manager (no others are packaged yet so this is enabled by default,
-    # no need to redefine it in your config for now)
-    #media-session.enable = true;
+    # Use the WirePlumber session manager
+    #wireplumber.enable = true;
   };
 
   # Enable touchpad support (enabled default in most desktopManager).
