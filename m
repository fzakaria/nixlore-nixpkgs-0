From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kodi: Add method for addons to add pkgs to PATH
Date: Fri, 28 Nov 2025 18:22:27 +0000
Message-ID: <466014.patch.5a1ba324cee9@nixpkgs.nixlore.dev>
In-Reply-To: <466014@nixpkgs.nixlore.dev>
References: <466014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466014/commits/5a1ba324cee9ca353010d91165d0d805b3a97dc1
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for sendtokodo -> yt-dlp to have deno available.
---
 pkgs/applications/video/kodi/wrapper.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/video/kodi/wrapper.nix b/pkgs/applications/video/kodi/wrapper.nix
index f1c4393e01b8..3f48477ca180 100644
--- a/pkgs/applications/video/kodi/wrapper.nix
+++ b/pkgs/applications/video/kodi/wrapper.nix
@@ -28,6 +28,14 @@ let
     lib.concatMapStringsSep ":" (
       addon: "${addon}${kodiPackages.addonDir}/${addon.namespace}/${addon.pythonPath}"
     ) addonsWithPythonPath;
+
+  # each kodi addon can ask to add packages to the kodi PATH.
+  # E.g. sendtokodi asks to add deno. See any addon that supplies `passthru.pathPackages`.
+  pathPackages =
+    let
+      addonsHavingPathPackages = lib.filter (addon: addon ? pathPackages) addons;
+    in
+    lib.flatten (map (addon: addon.pathPackages) addonsHavingPathPackages);
 in
 
 buildEnv {
@@ -44,6 +52,7 @@ buildEnv {
     do
       makeWrapper ${kodi}/bin/$exe $out/bin/$exe \
         --prefix PYTHONPATH : ${requiredPythonPath}:${additionalPythonPath} \
+        --prefix PATH : ${lib.makeBinPath pathPackages} \
         --prefix KODI_HOME : $out/share/kodi \
         --prefix LD_LIBRARY_PATH ":" "${
           lib.makeLibraryPath (lib.concatMap (plugin: plugin.extraRuntimeDependencies or [ ]) addons)
