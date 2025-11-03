From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgit: init at 0.0.11
Date: Mon, 03 Nov 2025 01:36:51 +0000
Message-ID: <457959.patch.e5289ddbe080@nixpkgs.nixlore.dev>
In-Reply-To: <457959@nixpkgs.nixlore.dev>
References: <457959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457959/commits/e5289ddbe0807945885eb5f8b956851057cd24e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgit/lock.json   | 16 ++++++++++++++++
 pkgs/by-name/pk/pkgit/package.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgit/lock.json
 create mode 100644 pkgs/by-name/pk/pkgit/package.nix

diff --git a/pkgs/by-name/pk/pkgit/lock.json b/pkgs/by-name/pk/pkgit/lock.json
new file mode 100644
index 000000000000..c8088905d81b
--- /dev/null
+++ b/pkgs/by-name/pk/pkgit/lock.json
@@ -0,0 +1,16 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/xvqx70fl7697g5rd00ch51baxrymkqxd-source",
+      "rev": "d297f5a81be2472905d367aa675dcbbca6e7a5d2",
+      "sha256": "0dax2bfzwygx4142qywib9n4z3h3cvvr5dy2h3jy35iizg16iqka",
+      "url": "https://github.com/NimParsers/parsetoml/archive/d297f5a81be2472905d367aa675dcbbca6e7a5d2.tar.gz",
+      "ref": "v0.7.2",
+      "packages": [
+        "parsetoml"
+      ],
+      "srcDir": "src"
+    }
+  ]
+}
diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
new file mode 100644
index 000000000000..d21fe6b0c68d
--- /dev/null
+++ b/pkgs/by-name/pk/pkgit/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "pkgit";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "dacctal";
+    repo = "pkgit";
+    tag = finalAttrs.version;
+    hash = "sha256-k9egbZD7V2EdIQRTJ8kVic7pNvAvIln5O+ke1lciCT8=";
+  };
+
+  lockFile = ./lock.json;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Compile & install packages directly from the git repository";
+    homepage = "https://github.com/dacctal/pkgit";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "pkgit";
+  };
+})
