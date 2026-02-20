From: "Adam Colwell" <adam@colwell.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] larksuite: [WIP] Fixing links breaks meeting
Date: Fri, 20 Feb 2026 06:28:42 +0000
Message-ID: <492376.patch.0e94e1a11cd9@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376/commits/0e94e1a11cd967d0cd31dea2848ed813de00254f
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/larksuite/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix
index d3f17d03cf77..c68b9631e643 100644
--- a/pkgs/by-name/la/larksuite/package.nix
+++ b/pkgs/by-name/la/larksuite/package.nix
@@ -178,16 +178,21 @@ stdenv.mkDerivation {
     substituteInPlace $out/share/applications/bytedance-lark.desktop \
       --replace-fail /usr/bin/bytedance-lark-stable $out/opt/bytedance/lark/bytedance-lark
 
-    # Wrap lark, vulcan, and video_conference_sdk
-    # - lark: main executable
+    # Remove bundled xdg utilities that don't work on NixOS
+    # This forces the system to use NixOS's xdg-utils which work correctly
+#    rm -f $out/opt/bytedance/lark/vulcan/xdg-mime
+#    rm -f $out/opt/bytedance/lark/vulcan/xdg-settings
+
+    # Wrap the actual Electron binaries (not upstream's shell scripts)
+    # - lark: main executable (Electron binary)
     # - vulcan/vulcan: Electron browser used for rendering
     # - video_conference_sdk: video meeting child process
+    # Note: bytedance-lark is kept as-is (upstream's shell script handles xdg-utils)
     for executable in $out/opt/bytedance/lark/{lark,vulcan/vulcan,video_conference_sdk}; do
       wrapProgram $executable \
-        --set ELECTRON_DISABLE_SANDBOX 1 \
+        --set ELECTRON_DISABLE_SANDBOX 0 \
         --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-        --prefix LD_LIBRARY_PATH : ${rpath}:$out/opt/bytedance/lark:${addDriverRunpath.driverLink}/share \
-        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+#        --prefix LD_LIBRARY_PATH : ${rpath}:$out/opt/bytedance/lark:${addDriverRunpath.driverLink}/share \
         ${lib.optionalString (
           commandLineArgs != ""
         ) "--add-flags ${lib.escapeShellArg commandLineArgs}"}
