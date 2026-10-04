From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mako: offer upstream meson options, drop stale deps
Date: Sun, 04 Oct 2026 14:27:33 +0000
Message-ID: <570161.patch.271a6684e93c@nixpkgs.nixlore.dev>
In-Reply-To: <570161@nixpkgs.nixlore.dev>
References: <570161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570161/commits/271a6684e93cff3a0ca10c399afb0081520da822
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mako/package.nix | 49 +++++++++++++++++---------------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index 75c399acd796..25712d8b068b 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -7,17 +7,28 @@
   pkg-config,
   scdoc,
   systemdMinimal,
+  basu,
+  elogind,
   pango,
   cairo,
   gdk-pixbuf,
-  jq,
-  bash,
   wayland,
   wayland-scanner,
   wayland-protocols,
-  wrapGAppsHook3,
+
+  busProvider ? "libsystemd",
+  withManPages ? true,
+  withBashCompletions ? true,
+  withFishCompletions ? true,
+  withZshCompletions ? true,
 }:
 
+assert lib.assertOneOf "busProvider" busProvider [
+  "libsystemd"
+  "libelogind"
+  "basu"
+];
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "mako";
   version = "1.11.0";
@@ -35,37 +46,29 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    scdoc
     wayland-protocols
-    wrapGAppsHook3
     wayland-scanner
-  ];
+  ]
+  ++ lib.optional withManPages scdoc;
   buildInputs = [
-    systemdMinimal
     pango
     cairo
     gdk-pixbuf
     wayland
-  ];
+  ]
+  ++ lib.optional (busProvider == "libsystemd") systemdMinimal
+  ++ lib.optional (busProvider == "libelogind") elogind
+  ++ lib.optional (busProvider == "basu") basu;
 
   mesonFlags = [
-    "-Dzsh-completions=true"
-    "-Dsd-bus-provider=libsystemd"
+    (lib.mesonBool "bash-completions" withBashCompletions)
+    (lib.mesonBool "fish-completions" withFishCompletions)
+    (lib.mesonBool "zsh-completions" withZshCompletions)
+    (lib.mesonEnable "man-pages" withManPages)
+    (lib.mesonOption "sd-bus-provider" busProvider)
   ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${
-        lib.makeBinPath [
-          systemdMinimal # for busctl
-          jq
-          bash
-        ]
-      }"
-    )
-  '';
-
-  postInstall = ''
+  postInstall = lib.optionalString (busProvider == "libsystemd") ''
     mkdir -p $out/lib/systemd/user
     substitute $src/contrib/systemd/mako.service $out/lib/systemd/user/mako.service \
       --replace-fail '/usr/bin' "$out/bin"
