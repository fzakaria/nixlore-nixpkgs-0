From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ags_1: migrate to typescript 7
Date: Sun, 06 Sep 2026 18:54:42 +0000
Message-ID: <560643.patch.38eaafbf2905@nixpkgs.nixlore.dev>
In-Reply-To: <560643@nixpkgs.nixlore.dev>
References: <560643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560643/commits/38eaafbf2905b409a9e23eb70d8b646f187aeea1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags_1/package.nix | 10 ++++++++--
 pkgs/by-name/ag/ags_1/ts7.patch   | 27 +++++++++++++++++++++++++++
 2 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ag/ags_1/ts7.patch

diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
index a85aa32ad2e9..0255979c6b5d 100644
--- a/pkgs/by-name/ag/ags_1/package.nix
+++ b/pkgs/by-name/ag/ags_1/package.nix
@@ -14,7 +14,7 @@
   libsoup_3,
   networkmanager,
   upower,
-  typescript_5,
+  typescript_7,
   wrapGAppsHook3,
   linux-pam,
   nix-update-script,
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
     pkg-config
     gjs
     gobject-introspection
-    typescript_5
+    typescript_7
     wrapGAppsHook3
   ];
 
@@ -62,10 +62,16 @@ buildNpmPackage (finalAttrs: {
   patches = [
     # Workaround for TypeScript 5.9: https://github.com/Aylur/ags/issues/725#issuecomment-3070009695
     ./ts59.patch
+    # Workaround for TypeScript 7
+    ./ts7.patch
   ];
 
   postPatch = ''
     chmod u+x ./post_install.sh && patchShebangs ./post_install.sh
+
+    # JS ERROR: TypeError: Repository.prepend_search_path is not a function
+    substituteInPlace src/com.github.Aylur.ags.js.in \
+      --replace-fail "Repository.prepend" "Repository.dup_default().prepend"
   '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ag/ags_1/ts7.patch b/pkgs/by-name/ag/ags_1/ts7.patch
new file mode 100644
index 000000000000..37950d41e439
--- /dev/null
+++ b/pkgs/by-name/ag/ags_1/ts7.patch
@@ -0,0 +1,27 @@
+diff --git a/tsconfig.json b/tsconfig.json
+index 7f3406d..f03a43a 100644
+--- a/tsconfig.json
++++ b/tsconfig.json
+@@ -9,11 +9,20 @@
+         "checkJs": false,
+         "outDir": "_build/tsc-out",
+         "strict": true,
+-        "moduleResolution": "node",
+-        "baseUrl": ".",
++        "rootDir": "./src",
+         "typeRoots": [
+             "./node_modules/@girs"
+         ],
++        "types": [
++            "cairo-1.0",
++            "dbusmenugtk3-0.4",
++            "gjs",
++            "gtk-3.0",
++            "gvc-1.0",
++            "nm-1.0",
++            "notify-0.7",
++            "soup-3.0"
++        ],
+         "skipLibCheck": true,
+         "forceConsistentCasingInFileNames": true
+     },
