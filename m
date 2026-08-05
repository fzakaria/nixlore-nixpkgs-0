From: "Avery Freeman" <averyfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansipath: init at 0.1.1
Date: Wed, 05 Aug 2026 01:30:49 +0000
Message-ID: <549364.patch.9c6919880bae@nixpkgs.nixlore.dev>
In-Reply-To: <549364@nixpkgs.nixlore.dev>
References: <549364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549364/commits/9c6919880bae2854dc183c40366345bccf217b28
X-GitHub-Login: averyfreeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansipath/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/an/ansipath/package.nix

diff --git a/pkgs/by-name/an/ansipath/package.nix b/pkgs/by-name/an/ansipath/package.nix
new file mode 100644
index 000000000000..051db72fe218
--- /dev/null
+++ b/pkgs/by-name/an/ansipath/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ansipath";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "averyfreeman";
+    repo = "ansipath";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0BIkl1uM/WYm/xUUL1le+Lv3QGPg3/n9F1bav4Ux1nc=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  pythonImportsCheck = [ "ansipath" ];
+
+  meta = {
+    description = "A colorized diagnostic view of shell PATH entries";
+    homepage = "https://github.com/averyfreeman/ansipath";
+    changelog = "https://github.com/averyfreeman/ansipath/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "ansipath";
+    platforms = lib.platforms.unix;
+  };
+})
