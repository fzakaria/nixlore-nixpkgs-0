From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-github-install: drop
Date: Tue, 26 Aug 2025 00:04:52 +0000
Message-ID: <436942.patch.ddc03319fe55@nixpkgs.nixlore.dev>
In-Reply-To: <436942@nixpkgs.nixlore.dev>
References: <436942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436942/commits/ddc03319fe55663e2273cbb8689db475ea42bce5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elm-github-install/default.nix            | 30 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/tools/package-management/elm-github-install/default.nix

diff --git a/pkgs/tools/package-management/elm-github-install/default.nix b/pkgs/tools/package-management/elm-github-install/default.nix
deleted file mode 100644
index d5b945fcb205..000000000000
--- a/pkgs/tools/package-management/elm-github-install/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-bundlerEnv rec {
-  pname = "elm_install";
-  name = "elm-github-install-${version}";
-
-  version = (import ./gemset.nix).elm_install.version;
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "elm-github-install";
-
-  meta = with lib; {
-    description = "Install Elm packages from git repositories";
-    homepage = "https://github.com/gdotdesign/elm-github-install";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      roberth
-      nicknovitski
-    ];
-    platforms = platforms.all;
-    mainProgram = "elm-install";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ada5eb0b9855..de409c4563d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -799,7 +799,7 @@ mapAliases {
   eintopf = lauti; # Project was renamed, added 2025-05-01
   elasticsearch7Plugins = elasticsearchPlugins;
   electronplayer = throw "'electronplayer' has been removed as it had been discontinued upstream since October 2024"; # Added 2024-12-17
-
+  elm-github-install = throw "'elm-github-install' has been removed as it is abandoned upstream and only supports Elm 0.18.0"; # Added 2025-08-25
   element-desktop-wayland = throw "element-desktop-wayland has been removed. Consider setting NIXOS_OZONE_WL=1 via 'environment.sessionVariables' instead"; # Added 2024-12-17
   elementsd-simplicity = throw "'elementsd-simplicity' has been removed due to lack of maintenance, consider using 'elementsd' instead"; # Added 2025-06-04
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d0914e36e76..2fe0f1fdcafc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2045,8 +2045,6 @@ with pkgs;
     conf = config.element-web.conf or { };
   };
 
-  elm-github-install = callPackage ../tools/package-management/elm-github-install { };
-
   espanso-wayland = espanso.override {
     x11Support = false;
     waylandSupport = !stdenv.hostPlatform.isDarwin;
