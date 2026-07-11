From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] drawterm: modernize
Date: Sat, 11 Jul 2026 06:00:14 +0000
Message-ID: <540634.patch.f4699037884e@nixpkgs.nixlore.dev>
In-Reply-To: <540634@nixpkgs.nixlore.dev>
References: <540634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540634/commits/f4699037884ed430d7149a67329013365d4899fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 01c116e2c943..41305ef3a9e1 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation {
     ];
 
   installPhase = ''
+    runHook preInstall
     installManPage drawterm.1
   ''
   + lib.optionalString withWayland ''
@@ -79,13 +80,16 @@ stdenv.mkDerivation {
     # wrapping the oss output with pulse seems to be the easiest
     mv drawterm drawterm.bin
     install -Dm755 -t $out/bin/ drawterm.bin
-    makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
+    makeWrapper ${lib.getExe' pulseaudio "padsp"} $out/bin/drawterm --add-flags $out/bin/drawterm.bin
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications,bin}
     mv gui-cocoa/drawterm.app $out/Applications/
     mv drawterm $out/Applications/drawterm.app/
     ln -s $out/Applications/drawterm.app/drawterm $out/bin/
+  ''
+  + ''
+    runHook postInstall
   '';
 
   passthru = {
