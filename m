From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] electron_41: remove no longer needed patch
Date: Thu, 16 Apr 2026 22:14:27 +0000
Message-ID: <510723.patch.ee19b8aa16c8@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/ee19b8aa16c8b6cfe8d62f45762556dae8df7110
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed skia patch_dir in https://github.com/electron/electron/commit/21f9474f4f3d9787c5514884107e748095c59bf1

(cherry picked from commit f5b75578b4e1fbcb4ee558927895db1a083e212f)
---
 .../tools/electron/41-skia-patchdir.patch            | 12 ------------
 pkgs/development/tools/electron/common.nix           |  3 ---
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/development/tools/electron/41-skia-patchdir.patch

diff --git a/pkgs/development/tools/electron/41-skia-patchdir.patch b/pkgs/development/tools/electron/41-skia-patchdir.patch
deleted file mode 100644
index 9612d4292b85..000000000000
--- a/pkgs/development/tools/electron/41-skia-patchdir.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/electron/patches/config.json b/electron/patches/config.json
-index ed42ff8123..7af1c839cc 100644
---- a/electron/patches/config.json
-+++ b/electron/patches/config.json
-@@ -12,6 +12,6 @@
-   { "patch_dir": "src/electron/patches/ReactiveObjC", "repo": "src/third_party/squirrel.mac/vendor/ReactiveObjC" },
-   { "patch_dir": "src/electron/patches/webrtc", "repo": "src/third_party/webrtc" },
-   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
--  { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia/src" },
-+  { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
-   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" }
- ]
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 637f4b471480..cfd724894ca9 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -131,9 +131,6 @@ in
     ]
     ++ lib.optionals (lib.versions.major info.version == "39") [
       ./39-angle-patchdir.patch
-    ]
-    ++ lib.optionals (lib.versions.major info.version == "41") [
-      ./41-skia-patchdir.patch
     ];
 
   postPatch = ''
