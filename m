From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] cosmic-ext-applet-sysinfo: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:18 +0000
Message-ID: <574150.patch.f53f46502610@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/f53f46502610c7fff7e1ea7df545e15b5e6616dd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index ff0d5ac2bb27..d413e8ad5ecf 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
@@ -37,6 +37,10 @@ rustPlatform.buildRustPackage {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  postInstall = ''
+    install -Dm644 data/io.github.cosmic_utils.sysinfo-applet.metainfo.xml -t $out/share/metainfo
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version"
