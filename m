From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] electron_41: fix build
Date: Sat, 14 Mar 2026 22:01:31 +0000
Message-ID: <499929.patch.97e9b90e2747@nixpkgs.nixlore.dev>
In-Reply-To: <499929@nixpkgs.nixlore.dev>
References: <499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499929/commits/97e9b90e2747476bf110a22df28eb6c8dea2502b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31309a4d307ebf71481d5bc8c2cc6f8afe77c00e)
---
 .../tools/electron/41-skia-patchdir.patch            | 12 ++++++++++++
 pkgs/development/tools/electron/common.nix           |  3 +++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/tools/electron/41-skia-patchdir.patch

diff --git a/pkgs/development/tools/electron/41-skia-patchdir.patch b/pkgs/development/tools/electron/41-skia-patchdir.patch
new file mode 100644
index 000000000000..9612d4292b85
--- /dev/null
+++ b/pkgs/development/tools/electron/41-skia-patchdir.patch
@@ -0,0 +1,12 @@
+diff --git a/electron/patches/config.json b/electron/patches/config.json
+index ed42ff8123..7af1c839cc 100644
+--- a/electron/patches/config.json
++++ b/electron/patches/config.json
+@@ -12,6 +12,6 @@
+   { "patch_dir": "src/electron/patches/ReactiveObjC", "repo": "src/third_party/squirrel.mac/vendor/ReactiveObjC" },
+   { "patch_dir": "src/electron/patches/webrtc", "repo": "src/third_party/webrtc" },
+   { "patch_dir": "src/electron/patches/reclient-configs", "repo": "src/third_party/engflow-reclient-configs" },
+-  { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia/src" },
++  { "patch_dir": "src/electron/patches/skia", "repo": "src/third_party/skia" },
+   { "patch_dir": "src/electron/patches/sqlite", "repo": "src/third_party/sqlite/src" }
+ ]
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 770838acd89b..9426218be253 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -144,6 +144,9 @@ in
         url = "https://github.com/chromium/chromium/commit/9415f40bc6f853547f791e633be638c71368ce56.patch";
         hash = "sha256-+M4gI77SoQ4dYIe/iGFgIwF1fS/6KQ8s16vj8ht/rik=";
       })
+    ]
+    ++ lib.optionals (lib.versions.major info.version == "41") [
+      ./41-skia-patchdir.patch
     ];
 
   postPatch = ''
