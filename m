From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Thu, 30 Oct 2025 03:57:45 +0000
Message-ID: <456893.patch.e945ddb9e444@nixpkgs.nixlore.dev>
In-Reply-To: <456893@nixpkgs.nixlore.dev>
References: <456893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456893/commits/e945ddb9e444554b806ddefa31ff58ba10ed37ec
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 71 +++++++++++++++++-------------
 1 file changed, 40 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index a29b23d63d93..24e4cbfdb60b 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -7,50 +7,59 @@
   gawk,
   gnused,
   jujutsu,
+  python3,
   makeWrapper,
   stdenv,
+  util-linux,
+  pandoc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jj-fzf";
-  version = "0.33.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
-    tag = "v${version}";
-    hash = "sha256-iVgX2Lu06t1pCQl5ZGgl3+lTv4HAPKbD/83STDtYhdU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D jj-fzf $out/bin/jj-fzf
-    substituteInPlace $out/bin/jj-fzf \
-      --replace-fail "/usr/bin/env bash" "${lib.getExe bashInteractive}"
-    wrapProgram $out/bin/jj-fzf \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          bashInteractive
-          coreutils
-          fzf
-          gawk
-          gnused
-          jujutsu
-        ]
-      }
-    runHook postInstall
+  nativeBuildInputs = [
+    makeWrapper
+    pandoc
+  ];
+
+  buildInputs = [
+    bashInteractive
+    jujutsu
+    fzf
+    gawk
+    gnused
+    coreutils
+    util-linux
+    python3
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    rm -f $out/libexec/jj-fzf-*/{README.md,NEWS.md,sfx.sh}
+     patchShebangs $out
+     wrapProgram $out/bin/jj-fzf \
+       --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Text UI for Jujutsu based on fzf";
     homepage = "https://github.com/tim-janik/jj-fzf";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ bbigras ];
-    platforms = platforms.all;
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ bbigras ];
+    platforms = lib.platforms.all;
+    mainProgram = "jj-fzf";
   };
-}
+})
