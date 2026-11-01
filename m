From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uhexen2: enable strictDeps
Date: Sun, 01 Nov 2026 18:31:29 +0000
Message-ID: <581873.patch.a99d067c8b78@nixpkgs.nixlore.dev>
In-Reply-To: <581873@nixpkgs.nixlore.dev>
References: <581873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581873/commits/a99d067c8b78808fae2bcb85fe4d3fe932d4232f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhexen2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index 3e6ccf2c99fd..838da99860d5 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation {
     rev = "4ef664bc41e3998b0d2a55ff1166dadf34c936be";
   };
 
+  nativeBuildInputs = [
+    SDL # for sdl-config
+  ];
+
   buildInputs = [
     SDL
     alsa-lib
@@ -31,6 +35,8 @@ stdenv.mkDerivation {
     xdelta
   ];
 
+  strictDeps = true;
+
   makeFiles = [
     "engine/hexen2 glh2"
     "engine/hexen2 clean"
