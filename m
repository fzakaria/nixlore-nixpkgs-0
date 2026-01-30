From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] screenfetch: run install pre,post hooks
Date: Fri, 30 Jan 2026 13:39:38 +0000
Message-ID: <485329.patch.af588ef34843@nixpkgs.nixlore.dev>
In-Reply-To: <485329@nixpkgs.nixlore.dev>
References: <485329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485329/commits/af588ef34843ea125197054a581967695d4d5967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenfetch/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/screenfetch/package.nix b/pkgs/by-name/sc/screenfetch/package.nix
index 323f4cd0cbf1..96620e10bd25 100644
--- a/pkgs/by-name/sc/screenfetch/package.nix
+++ b/pkgs/by-name/sc/screenfetch/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm 0755 screenfetch-dev $out/bin/screenfetch
     install -Dm 0644 screenfetch.1 $out/share/man/man1/screenfetch.1
     install -Dm 0644 -t $out/share/doc/screenfetch CHANGELOG COPYING README.mkdn TODO
@@ -68,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs $out/bin/screenfetch
     wrapProgram "$out/bin/screenfetch" \
       --prefix PATH : ${path}
+
+    runHook postInstall
   '';
 
   meta = {
