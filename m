From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] electron_40: fix build
Date: Thu, 16 Apr 2026 22:14:28 +0000
Message-ID: <510723.patch.ad2f30efd936@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/ad2f30efd93674b68d3c324dc550521e843c771c
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 889f33c909e14ffbe9e70c764ec23efbc4181239)
---
 .../tools/electron/40-angle-patchdir.patch            | 11 +++++++++++
 pkgs/development/tools/electron/common.nix            |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/electron/40-angle-patchdir.patch

diff --git a/pkgs/development/tools/electron/40-angle-patchdir.patch b/pkgs/development/tools/electron/40-angle-patchdir.patch
new file mode 100644
index 000000000000..595d93b35891
--- /dev/null
+++ b/pkgs/development/tools/electron/40-angle-patchdir.patch
@@ -0,0 +1,11 @@
+diff --git a/electron/patches/config.json b/electron/patches/config.json
+index f5dbe8600f..9e1e5e0704 100644
+--- a/electron/patches/config.json
++++ b/electron/patches/config.json
+@@ -15,5 +15,5 @@
+   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
+   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
+   { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
+-  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle/src" }
++  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle" }
+ ]
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index cfd724894ca9..7f17d0c26680 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -131,6 +131,9 @@ in
     ]
     ++ lib.optionals (lib.versions.major info.version == "39") [
       ./39-angle-patchdir.patch
+    ]
+    ++ lib.optionals (lib.versions.major info.version == "40") [
+      ./40-angle-patchdir.patch
     ];
 
   postPatch = ''
