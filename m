From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: use finalAttrs
Date: Fri, 27 Nov 2026 16:27:21 +0000
Message-ID: <594252.patch.298072501c0e@nixpkgs.nixlore.dev>
In-Reply-To: <594252@nixpkgs.nixlore.dev>
References: <594252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594252/commits/298072501c0eb31b9f96f776aa372e8af1823aa2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifast/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 219851cbce73..ef063a83828b 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -38,7 +38,7 @@ let
     libpulseaudio
   ];
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotifast";
   version = "0.17.2";
 
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "crmne";
     repo = "spotifast";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ccMYbLHgoHYzb+ikQgfegheLNTB6t6Bx7o9VAoqlPCg=";
   };
 
@@ -126,8 +126,8 @@ rustPlatform.buildRustPackage rec {
       cp "$out/bin/spotifast" "$app/MacOS/$executable"
       icnsify packaging/macos/icon-1024.png -o "$app/Resources/spotifast.icns"
       substitute packaging/macos/Info.plist "$app/Info.plist" \
-        --replace-fail __VERSION__ "${version}" \
-        --replace-fail __BUILD__ "${lib.head (lib.splitString "-" version)}" \
+        --replace-fail __VERSION__ "${finalAttrs.version}" \
+        --replace-fail __BUILD__ "${lib.head (lib.splitString "-" finalAttrs.version)}" \
         --replace-fail __EXECUTABLE__ "$executable" \
         --replace-fail __IDENTIFIER__ "$identifier"
     '';
@@ -143,10 +143,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Fast native Spotify client with local playback and Spotify Connect";
     homepage = "https://spotifast.rocks";
-    changelog = "https://github.com/crmne/spotifast/releases/tag/v${version}";
+    changelog = "https://github.com/crmne/spotifast/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ DmitrySkibitsky ];
     mainProgram = "spotifast";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
