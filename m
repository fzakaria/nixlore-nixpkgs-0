From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: 0.36.2 -> 0.40.1
Date: Sat, 07 Nov 2026 13:22:31 +0000
Message-ID: <584484.patch.3ea5362d2935@nixpkgs.nixlore.dev>
In-Reply-To: <584484@nixpkgs.nixlore.dev>
References: <584484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584484/commits/3ea5362d2935b4e10a8733608b5090e88330887f
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3status-rust/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
index 4da8b0fe99c1..84b94aeec42d 100644
--- a/pkgs/by-name/i3/i3status-rust/package.nix
+++ b/pkgs/by-name/i3/i3status-rust/package.nix
@@ -20,20 +20,23 @@
   withICUCalendar ? false,
   withPipewire ? true,
   withNotmuch ? false,
+  withSpeedtest ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "i3status-rust";
-  version = "0.36.2";
+  version = "0.40.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "greshake";
     repo = "i3status-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MdHCf3H4KQFPreaIGDfMByd3u4Tg56rbWd+HhwMhL1o=";
+    hash = "sha256-iYSPyL9f/kyVnI0m/9j1GoHbaSJ2LIdfAglI1mLdH5M=";
   };
 
-  cargoHash = "sha256-3tS3P4CLoi5fUymYBomz4Ltmw6idzjflhfAIKfXIK8U=";
+  cargoHash = "sha256-R3GAQMpF6g8HLPcQBj53n6DXIh8yk4bJx3EFFCf9oJ4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -60,11 +63,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
   ++ (lib.optionals withPipewire [ "pipewire" ])
-  ++ (lib.optionals withNotmuch [ "notmuch" ]);
+  ++ (lib.optionals withNotmuch [ "notmuch" ])
+  ++ (lib.optionals withSpeedtest [ "speedtest" ]);
 
   prePatch = ''
     substituteInPlace src/util.rs \
-      --replace "/usr/share/i3status-rust" "$out/share"
+      --replace-fail "/usr/share" "$out/share"
   '';
 
   postBuild = ''
@@ -72,8 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    mkdir -p $out/share
-    cp -R examples files/* $out/share
+    mkdir -p $out/share/i3status-rust
+    cp -R examples files/* $out/share/i3status-rust
     installManPage man/*
   '';
 
