From: "Sibyl" <129029530+yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: restore mcp-server AOT snapshot trailer after patchelf
Date: Mon, 07 Dec 2026 03:34:11 +0000
Message-ID: <598579.patch.9e113d4357a3@nixpkgs.nixlore.dev>
In-Reply-To: <598579@nixpkgs.nixlore.dev>
References: <598579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598579/commits/9e113d4357a371ef61a7f80e0f74d550ec9cba50
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reqable/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index a38566fbe0c2..192cbc78432a 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -69,11 +69,17 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/share/applications/reqable.desktop \
       --replace-fail "/usr/share/reqable/" ""
 
+    # Dart AOT executables locate their snapshot through a trailer at the end of the file.
+    # patchelf appends data after it, so save it here and restore it after patching.
+    tail -c 16 $out/share/reqable/mcp-server > $NIX_BUILD_TOP/mcp-server-trailer
+
     runHook postInstall
   '';
 
   dontWrapGApps = true;
 
+  dontAutoPatchelf = true;
+
   preFixup = ''
     makeWrapper $out/share/reqable/reqable $out/bin/reqable \
       --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
@@ -82,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/share/pixmaps
   '';
 
+  postFixup = ''
+    autoPatchelf $out
+    cat $NIX_BUILD_TOP/mcp-server-trailer >> $out/share/reqable/mcp-server
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
