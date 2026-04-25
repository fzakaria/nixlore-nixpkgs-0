From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlt: gate frei0r/LADSPA env vars to Linux, use --replace-fail in postFixup
Date: Sat, 25 Apr 2026 18:48:24 +0000
Message-ID: <513428.patch.a0767e8e9089@nixpkgs.nixlore.dev>
In-Reply-To: <513428@nixpkgs.nixlore.dev>
References: <513428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513428/commits/a0767e8e90898ba46d5b0941d377c98a3906e85b
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlt/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index aba7a2d56717..ddbea8bdf156 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -135,16 +135,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preFixup = ''
-    wrapProgram $out/bin/melt \
-      --prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1 \
-      ${lib.optionalString enableJackrack "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"} \
-      ${lib.optionalString (qt != null) "\${qtWrapperArgs[@]}"}
-
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/melt \
+        --prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1 \
+        ${lib.optionalString enableJackrack "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"}
+    ''}
+    ${lib.optionalString (qt != null) ''
+      wrapProgram $out/bin/melt \
+        "''${qtWrapperArgs[@]}"
+    ''}
   '';
 
   postFixup = ''
     substituteInPlace "$dev"/lib/pkgconfig/mlt-framework-7.pc \
-      --replace '=''${prefix}//' '=/'
+      --replace-fail '=''${prefix}//' '=/'
   '';
 
   passthru = {
