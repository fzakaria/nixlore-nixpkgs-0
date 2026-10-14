From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/42] cosmic-ext-applet-weather: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:19 +0000
Message-ID: <574150.patch.f43fd02ea6d9@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/f43fd02ea6d9737aef2badfd790d1aaf44c873ce
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/co/cosmic-ext-applet-weather/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
index 451c63ece359..85315ba26723 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
@@ -37,6 +37,10 @@ rustPlatform.buildRustPackage {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  postInstall = ''
+    install -Dm644 data/io.github.cosmic_utils.weather-applet.metainfo.xml -t $out/share/metainfo
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version"
