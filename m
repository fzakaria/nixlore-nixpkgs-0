From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] electron_39: fix build
Date: Sat, 14 Mar 2026 22:01:32 +0000
Message-ID: <499929.patch.582037a54cf0@nixpkgs.nixlore.dev>
In-Reply-To: <499929@nixpkgs.nixlore.dev>
References: <499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499929/commits/582037a54cf0926735bbe6038a886ba673c2c8b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75f3ff834f4b8410b3b0a95765a90c5ad70df9b9)
---
 .../tools/electron/39-angle-patchdir.patch            | 11 +++++++++++
 pkgs/development/tools/electron/common.nix            |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/electron/39-angle-patchdir.patch

diff --git a/pkgs/development/tools/electron/39-angle-patchdir.patch b/pkgs/development/tools/electron/39-angle-patchdir.patch
new file mode 100644
index 000000000000..3f4ea6de2262
--- /dev/null
+++ b/pkgs/development/tools/electron/39-angle-patchdir.patch
@@ -0,0 +1,11 @@
+diff --git a/patches/config.json b/patches/config.json
+index f5dbe8600f..9e1e5e0704 100644
+--- a/patches/config.json
++++ b/patches/config.json
+@@ -14,5 +14,5 @@
+   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
+   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" },
+   { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
+-  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle/src" }
++  { "patch_dir": "src/electron/patches/angle", "repo": "src/third_party/angle" }
+ ]
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 9426218be253..71d08b89f6b4 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -145,6 +145,9 @@ in
         hash = "sha256-+M4gI77SoQ4dYIe/iGFgIwF1fS/6KQ8s16vj8ht/rik=";
       })
     ]
+    ++ lib.optionals (lib.versions.major info.version == "39") [
+      ./39-angle-patchdir.patch
+    ]
     ++ lib.optionals (lib.versions.major info.version == "41") [
       ./41-skia-patchdir.patch
     ];
