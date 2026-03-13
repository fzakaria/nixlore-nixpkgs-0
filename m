From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] electron_41: fix build
Date: Fri, 13 Mar 2026 21:17:10 +0000
Message-ID: <499678.patch.31309a4d307e@nixpkgs.nixlore.dev>
In-Reply-To: <499678@nixpkgs.nixlore.dev>
References: <499678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499678/commits/31309a4d307ebf71481d5bc8c2cc6f8afe77c00e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 052b05af47d5..ab263d9da197 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -128,6 +128,9 @@ in
         url = "https://github.com/chromium/chromium/commit/9415f40bc6f853547f791e633be638c71368ce56.patch";
         hash = "sha256-+M4gI77SoQ4dYIe/iGFgIwF1fS/6KQ8s16vj8ht/rik=";
       })
+    ]
+    ++ lib.optionals (lib.versions.major info.version == "41") [
+      ./41-skia-patchdir.patch
     ];
 
   postPatch = ''
