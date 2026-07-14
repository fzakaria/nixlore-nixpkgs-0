From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-source.electron_40: remove, electron_40-bin: mark as insecure
Date: Tue, 14 Jul 2026 14:48:45 +0000
Message-ID: <537854.c4970537320@nixpkgs.nixlore.dev>
In-Reply-To: <537854@nixpkgs.nixlore.dev>
References: <537854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537854#issuecomment-4970537320
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~diff
diff --git a/pkgs/development/tools/electron/40-angle-patchdir.patch b/pkgs/development/tools/electron/40-angle-patchdir.patch
deleted file mode 100644
index 82a3b7f40eca..000000000000
--- a/pkgs/development/tools/electron/40-angle-patchdir.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/electron/patches/config.json b/electron/patches/config.json
-index f5dbe8600f..9e1e5e0704 100644
---- a/electron/patches/config.json
-+++ b/electron/patches/config.json
-@@ -15,5 +15,5 @@
-   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
-   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
-   { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
--  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle/src" },
-+  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle" },
-   { "patch_dir": "src/electron/patches/pdfium", "repo": "src/third_party/pdfium" },
-   { "patch_dir": "src/electron/patches/libaom", "repo": "src/third_party/libaom/source/libaom" }
- ]
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 33b98017767b..73ed0218786b 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -106,12 +106,6 @@ in
 
   src = null;
 
-  patches =
-    base.patches
-    ++ lib.optionals (lib.versions.major info.version == "40") [
-      ./40-angle-patchdir.patch
-    ];
-
   postPatch = ''
     mkdir -p third_party/jdk/current/bin
 
~~~
