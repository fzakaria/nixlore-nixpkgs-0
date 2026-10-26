From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: actually add ffmpeg to PATH
Date: Mon, 26 Oct 2026 20:18:22 +0000
Message-ID: <579377.patch.dee8c36b220e@nixpkgs.nixlore.dev>
In-Reply-To: <579377@nixpkgs.nixlore.dev>
References: <579377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579377/commits/dee8c36b220ebeefe630bc154e3ffb1a98553bb6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index ddd1e1d437d9..6d7ebd339fa7 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   ffmpeg,
+  makeBinaryWrapper,
   nodejs,
   npmHooks,
   fetchNpmDeps,
@@ -20,6 +21,7 @@ buildGoModule (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    makeBinaryWrapper
     nodejs
     npmHooks.npmConfigHook
   ];
@@ -53,14 +55,11 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  # for transcoding
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        ffmpeg
-      ]
-    }"
-  ];
+  postFixup = ''
+    # for transcoding
+    wrapProgram "$out/bin/seanime" \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+  '';
 
   passthru.updateScript = nix-update-script { };
 
