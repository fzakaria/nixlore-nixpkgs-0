From: "F. ICE" <fyhb233@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testlib: 0.9.41 -> 0.9.41-unstable-2026-02-06
Date: Sat, 30 May 2026 18:44:36 +0000
Message-ID: <526074.patch.a91a9a7d997b@nixpkgs.nixlore.dev>
In-Reply-To: <526074@nixpkgs.nixlore.dev>
References: <526074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526074/commits/a91a9a7d997b341554969788602043cd5185714a
X-GitHub-Login: fy-hb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not tagged or released 0.9.45 yet, but master testlib.h
already defines VERSION "0.9.45".

Update testlib to the current master snapshot at
1e4e8a24c79c6bad3becbdb5a332ffc352b7d5dd and version it as
0.9.41-unstable-2026-02-06, following the Nixpkgs convention for
unreleased snapshots.

Also install only $out/include/testlib.h, dropping
$out/include/testlib/testlib.h, so consumers can include <testlib.h>
as recommended upstream.

Update passthru.updateScript to track master and point meta.changelog
to the compare view from 0.9.41 to the packaged snapshot.

Assisted-by: OpenAI GPT-5
---
 pkgs/by-name/te/testlib/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/testlib/package.nix b/pkgs/by-name/te/testlib/package.nix
index 87106d90e51a..819184369ccd 100644
--- a/pkgs/by-name/te/testlib/package.nix
+++ b/pkgs/by-name/te/testlib/package.nix
@@ -7,27 +7,29 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "testlib";
-  version = "0.9.41";
+  version = "0.9.41-unstable-2026-02-06";
 
   src = fetchFromGitHub {
     owner = "MikeMirzayanov";
     repo = "testlib";
-    tag = finalAttrs.version;
-    hash = "sha256-AttzDYLDlpfL3Zvds6yBR/m6W/3UZKR+1LVylqOTQcw=";
+    rev = "1e4e8a24c79c6bad3becbdb5a332ffc352b7d5dd";
+    hash = "sha256-+gTiv/3glv5KfT6Hitcuh7uReSvI2j0ii1Ufr1vGfms=";
   };
 
   installPhase = ''
     runHook preInstall
-    install -Dt $out/include/testlib testlib.h
+    install -Dm644 testlib.h $out/include/testlib.h
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=master" ];
+  };
 
   meta = {
     description = "C++ library to develop competitive programming problems";
     homepage = "https://github.com/MikeMirzayanov/testlib";
-    changelog = "https://github.com/MikeMirzayanov/testlib/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/MikeMirzayanov/testlib/compare/0.9.41...${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     platforms = lib.platforms.all;
