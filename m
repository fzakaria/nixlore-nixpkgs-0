From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmountains: minor refactor; add ulysseszhan to maintainers
Date: Sun, 29 Nov 2026 08:36:56 +0000
Message-ID: <594945.patch.fabee9bc0072@nixpkgs.nixlore.dev>
In-Reply-To: <594945@nixpkgs.nixlore.dev>
References: <594945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594945/commits/fabee9bc0072904318dd7c91f724f0afd79e5cc2
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/xm/xmountains/package.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
index eb78769b7b99..cca538cb836b 100644
--- a/pkgs/by-name/xm/xmountains/package.nix
+++ b/pkgs/by-name/xm/xmountains/package.nix
@@ -6,6 +6,8 @@
   libx11,
   imake,
   gccmakedep,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xAXEa2QQgWR88o6Zx9ZtXXFYerJByqQ1FojaVkru/O8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     xbitmaps
     libx11
@@ -29,13 +34,29 @@ stdenv.mkDerivation (finalAttrs: {
     gccmakedep
   ];
 
-  installPhase = "install -Dm755 xmountains -t $out/bin";
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 xmountains -t $out/bin
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "X11 based fractal landscape generator";
     homepage = "https://spbooth.github.io/xmountains";
+    changelog = "https://github.com/spbooth/xmountains/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.hpndSellVariant;
-    maintainers = with lib.maintainers; [ djanatyn ];
+    maintainers = with lib.maintainers; [
+      djanatyn
+      ulysseszhan
+    ];
     mainProgram = "xmountains";
   };
 })
