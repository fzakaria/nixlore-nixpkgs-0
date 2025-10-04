From: "hotburger" <33610620+hotburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-luminous: wrap with runtime dependencies
Date: Sat, 04 Oct 2025 18:42:15 +0000
Message-ID: <448593.patch.3b15cb602262@nixpkgs.nixlore.dev>
In-Reply-To: <448593@nixpkgs.nixlore.dev>
References: <448593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448593/commits/3b15cb6022629fe6b10030ea12cc80f4f183b826
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/xd/xdg-desktop-portal-luminous/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
index 9534096a3eb2..9930544d03e8 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
@@ -8,6 +8,7 @@
   rustc,
   cargo,
   rustPlatform,
+  makeWrapper,
   xdg-desktop-portal,
   slurp,
   cairo,
@@ -15,6 +16,7 @@
   libxkbcommon,
   glib,
   pipewire,
+  wayland,
   nix-update-script,
 }:
 
@@ -42,11 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
+    makeWrapper
   ];
 
   buildInputs = [
     xdg-desktop-portal
-    slurp
     cairo
     pango
     glib
@@ -54,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
   ];
 
+  postInstall = ''
+    wrapProgram $out/libexec/xdg-desktop-portal-luminous \
+      --prefix PATH ":" ${lib.makeBinPath [ slurp ]} \
+      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath [ wayland ]}
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
