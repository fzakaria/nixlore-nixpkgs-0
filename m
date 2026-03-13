From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] electron_39: fix build
Date: Fri, 13 Mar 2026 21:17:11 +0000
Message-ID: <499678.patch.75f3ff834f4b@nixpkgs.nixlore.dev>
In-Reply-To: <499678@nixpkgs.nixlore.dev>
References: <499678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499678/commits/75f3ff834f4b8410b3b0a95765a90c5ad70df9b9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index ab263d9da197..f06739827857 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -129,6 +129,9 @@ in
         hash = "sha256-+M4gI77SoQ4dYIe/iGFgIwF1fS/6KQ8s16vj8ht/rik=";
       })
     ]
+    ++ lib.optionals (lib.versions.major info.version == "39") [
+      ./39-angle-patchdir.patch
+    ]
     ++ lib.optionals (lib.versions.major info.version == "41") [
       ./41-skia-patchdir.patch
     ];
