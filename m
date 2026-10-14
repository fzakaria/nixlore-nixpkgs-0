From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] emerald-legacy-launcher-unwrapped: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:21 +0000
Message-ID: <574150.patch.80bcd2af5746@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/80bcd2af5746b028924871881e7110709e69d96f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../by-name/em/emerald-legacy-launcher-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix b/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
index c89c8ced11bb..027d63a5e1a1 100644
--- a/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
@@ -78,6 +78,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
   '';
 
+  postInstall = ''
+    install -Dm644 flatpak/io.github.Emerald_Legacy_Launcher.Emerald_Legacy_Launcher.metainfo.xml \
+      -t $out/share/metainfo
+  '';
+
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : ${
