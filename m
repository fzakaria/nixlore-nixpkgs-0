From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium-xorg-conf: drop
Date: Mon, 25 May 2026 21:55:56 +0000
Message-ID: <524214.patch.116c3a4a700f@nixpkgs.nixlore.dev>
In-Reply-To: <524214@nixpkgs.nixlore.dev>
References: <524214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524214/commits/116c3a4a700fa3eee0726048c3a0d85e81e7202d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used by the `cmt` NixOS module (`services.xserver.cmt`), which was
removed [1].

[1] https://github.com/NixOS/nixpkgs/pull/518434
---
 pkgs/by-name/ch/chromium-xorg-conf/package.nix | 8 --------
 pkgs/top-level/aliases.nix                     | 1 +
 2 files changed, 1 insertion(+), 8 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chromium-xorg-conf/package.nix

diff --git a/pkgs/by-name/ch/chromium-xorg-conf/package.nix b/pkgs/by-name/ch/chromium-xorg-conf/package.nix
deleted file mode 100644
index d9608650ed9d..000000000000
--- a/pkgs/by-name/ch/chromium-xorg-conf/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ fetchFromGitiles }:
-
-fetchFromGitiles {
-  name = "chromium-xorg-conf";
-  url = "https://chromium.googlesource.com/chromiumos/platform/xorg-conf";
-  rev = "26fb9d57e195c7e467616b35b17e2b5d279c1514";
-  sha256 = "0643y3l3hjk4mv4lm3h9z56h990q6k11hcr10lcqppgsii0d3zcf";
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c498269dad82..555570dbd7da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -471,6 +471,7 @@ mapAliases {
   ChowPhaser = throw "'ChowPhaser' has been renamed to/replaced by 'chow-phaser'"; # Converted to throw 2025-10-27
   CHOWTapeModel = throw "'CHOWTapeModel' has been renamed to/replaced by 'chow-tape-model'"; # Converted to throw 2025-10-27
   chrome-gnome-shell = throw "'chrome-gnome-shell' has been renamed to/replaced by 'gnome-browser-connector'"; # Converted to throw 2025-10-27
+  chromium-xorg-conf = throw "'chromium-xorg-conf' has been removed as it was only used by the 'cmt' NixOS module, which was removed"; # Added 2026-05-25
   ci-edit = throw "'ci-edit' has been removed due to lack of maintenance upstream"; # Added 2025-08-26
   cinnamon-common = cinnamon; # Added 2025-08-06
   cisco-packet-tracer_8 = throw "'cisco-packet-tracer_8' has been removed as it vendored qt5 webengine. Consider updating to 'cisco-packet-tracer_9' instead."; # Added 2026-04-26
