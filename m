From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libudev-garden: init at 0.2.1
Date: Fri, 05 Jun 2026 22:09:41 +0000
Message-ID: <528606.patch.f35ddc4b17b6@nixpkgs.nixlore.dev>
In-Reply-To: <528606@nixpkgs.nixlore.dev>
References: <528606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528606/commits/f35ddc4b17b6bbd64c1a17296e3da8b497f2661b
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-garden/package.nix | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/li/libudev-garden/package.nix

diff --git a/pkgs/by-name/li/libudev-garden/package.nix b/pkgs/by-name/li/libudev-garden/package.nix
new file mode 100644
index 000000000000..a46695d9bc6b
--- /dev/null
+++ b/pkgs/by-name/li/libudev-garden/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libudev-garden";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Gardenhouse";
+    repo = "libudev-garden";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+95+3Hb6lkIhpNZF0pQdM9y5GxZCplp/o2nemZJb5Wc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://codeberg.org/Gardenhouse/libudev-garden";
+    description = "Daemonless replacement for libudev for use with gardendevd";
+    maintainers = with lib.maintainers; [
+      aanderse
+      choco98
+    ];
+    license = lib.licenses.isc;
+    pkgConfigModules = [ "libudev" ];
+    platforms = lib.platforms.linux;
+  };
+})
