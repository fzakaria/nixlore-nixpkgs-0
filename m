From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libmegapixels: init at 0.2.3
Date: Tue, 18 Nov 2025 17:59:43 +0000
Message-ID: <462954.patch.f6dc8fa8fbe2@nixpkgs.nixlore.dev>
In-Reply-To: <462954@nixpkgs.nixlore.dev>
References: <462954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462954/commits/f6dc8fa8fbe205ed8c228c964739f745abc7f4e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmegapixels/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/li/libmegapixels/package.nix

diff --git a/pkgs/by-name/li/libmegapixels/package.nix b/pkgs/by-name/li/libmegapixels/package.nix
new file mode 100644
index 000000000000..2ae5237f1fcb
--- /dev/null
+++ b/pkgs/by-name/li/libmegapixels/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitLab,
+  lib,
+  libconfig,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmegapixels";
+  version = "0.2.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    owner = "megapixels-org";
+    repo = "libmegapixels";
+    tag = finalAttrs.version;
+    hash = "sha256-YYZmjFLAswat++ojUaoYcJk+ruxT3qiuuLWfck23N1c=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libconfig
+  ];
+
+  doCheck = true;
+
+  meta = {
+    changelog = "https://gitlab.com/megapixels-org/libmegapixels/-/tags/${finalAttrs.src.tag}";
+    description = "Device abstraction for the Megapixels camera application";
+    homepage = "https://gitlab.com/megapixels-org/libmegapixels";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.linux;
+  };
+})
