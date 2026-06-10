From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: disable_xdg_mime patch
Date: Wed, 10 Jun 2026 02:42:29 +0000
Message-ID: <530190.patch.08008b65d0a2@nixpkgs.nixlore.dev>
In-Reply-To: <530190@nixpkgs.nixlore.dev>
References: <530190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530190/commits/08008b65d0a2c649b74a34c43d9ecd314ea46736
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/disable_xdg_mime.patch | 12 ++++++++++++
 pkgs/by-name/ve/vesktop/package.nix            | 14 +++++++++-----
 2 files changed, 21 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ve/vesktop/disable_xdg_mime.patch

diff --git a/pkgs/by-name/ve/vesktop/disable_xdg_mime.patch b/pkgs/by-name/ve/vesktop/disable_xdg_mime.patch
new file mode 100644
index 000000000000..5a1d646fdc28
--- /dev/null
+++ b/pkgs/by-name/ve/vesktop/disable_xdg_mime.patch
@@ -0,0 +1,12 @@
+diff --git a/src/main/utils/setAsDefaultProtocolClient.ts b/src/main/utils/setAsDefaultProtocolClient.ts
+index c4b3580..8361226 100644
+--- a/src/main/utils/setAsDefaultProtocolClient.ts
++++ b/src/main/utils/setAsDefaultProtocolClient.ts
+@@ -11,6 +11,7 @@ export async function setAsDefaultProtocolClient(protocol: string) {
+     if (process.platform !== "linux") {
+         return app.setAsDefaultProtocolClient(protocol);
+     }
++    return true;
+ 
+     // electron setAsDefaultProtocolClient uses xdg-settings instead of xdg-mime.
+     // xdg-settings had a bug where it would also register the app as a handler for text/html,
\ No newline at end of file
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 5bde8c1f72f8..29a52fe55bf7 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -77,11 +77,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  patches = lib.optional withSystemVencord (
-    replaceVars ./use_system_vencord.patch {
-      inherit vencord;
-    }
-  );
+  patches =
+    lib.optional withSystemVencord (
+      replaceVars ./use_system_vencord.patch {
+        inherit vencord;
+      }
+    )
+    # prevent vesktop from setting itself as a sceme handler on linux
+    # this is taken care of in the .desktop file already
+    ++ lib.optional stdenv.hostPlatform.isLinux ./disable_xdg_mime.patch;
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
