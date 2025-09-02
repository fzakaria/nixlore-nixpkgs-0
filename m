From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: Add manpage to output
Date: Tue, 02 Sep 2025 12:08:16 +0000
Message-ID: <439523.patch.d56c2c02e933@nixpkgs.nixlore.dev>
In-Reply-To: <439523@nixpkgs.nixlore.dev>
References: <439523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439523/commits/d56c2c02e933f4d4558bd79726db2625e46afd32
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3status-rust/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
index 9e0040faad70..d3f6491649fa 100644
--- a/pkgs/by-name/i3/i3status-rust/package.nix
+++ b/pkgs/by-name/i3/i3status-rust/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   makeWrapper,
+  installShellFiles,
   dbus,
   libpulseaudio,
   notmuch,
@@ -12,6 +13,7 @@
   lm_sensors,
   iw,
   iproute2,
+  pandoc,
   pipewire,
   withICUCalendar ? false,
   withPipewire ? true,
@@ -34,6 +36,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
+    installShellFiles
+    pandoc
   ]
   ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
 
@@ -59,9 +63,14 @@ rustPlatform.buildRustPackage rec {
       --replace "/usr/share/i3status-rust" "$out/share"
   '';
 
+  postBuild = ''
+    cargo xtask generate-manpage
+  '';
+
   postInstall = ''
     mkdir -p $out/share
     cp -R examples files/* $out/share
+    installManPage man/*
   '';
 
   postFixup = ''
