From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regreet: fix detection of available sessions
Date: Sat, 14 Feb 2026 17:28:12 +0000
Message-ID: <490452.patch.f8bfed1e5892@nixpkgs.nixlore.dev>
In-Reply-To: <490452@nixpkgs.nixlore.dev>
References: <490452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490452/commits/f8bfed1e58924e395e0ba467dfdc88698fd39726
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/regreet.nix  | 4 ++++
 pkgs/by-name/re/regreet/package.nix | 8 ++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 151ad3a623ca..20b749502ff7 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -168,6 +168,10 @@ in
           settingsFormat.generate "regreet.toml" cfg.settings;
     };
 
+    # link related .desktop files from compositors so that the program uses it
+    # it's expected that regreet is compiled with correct SESSION_DIRS
+    environment.pathsToLink = ["/share/xsessions" "/share/wayland-sessions"];
+
     systemd.tmpfiles.settings."10-regreet" =
       let
         defaultConfig = {
diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 0f673686620f..6550f8e19502 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -37,6 +37,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     librsvg
   ];
 
+  # default dirs doesn't exists on nixos, set dirs that will be created when using
+  # environment.pathsToLink = ["/share/xsessions" "/share/wayland-sessions"]
+  # default dirs is: /usr/share/xsessions:/usr/share/wayland-sessions
+  SESSION_DIRS = lib.strings.join ":" [
+    "/run/current-system/sw/share/xsessions"
+    "/run/current-system/sw/share/wayland-sessions"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
