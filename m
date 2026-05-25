From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buttui: init at a498bc38d581613ef07df74c255ba12f256c014f
Date: Mon, 25 May 2026 18:49:14 +0000
Message-ID: <524139.patch.7a2314d88a91@nixpkgs.nixlore.dev>
In-Reply-To: <524139@nixpkgs.nixlore.dev>
References: <524139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524139/commits/7a2314d88a91fa68c9e236b78e3d9454cc0109ae
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buttui/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/bu/buttui/package.nix

diff --git a/pkgs/by-name/bu/buttui/package.nix b/pkgs/by-name/bu/buttui/package.nix
new file mode 100644
index 000000000000..0056af133f6a
--- /dev/null
+++ b/pkgs/by-name/bu/buttui/package.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitea,
+  rustPlatform,
+  lib,
+  stdenv,
+  cargo,
+  pkg-config,
+  dbus,
+  udev,
+  alsa-lib,
+  pipewire,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "buttui";
+  version = "a498bc38d581613ef07df74c255ba12f256c014f";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "derZonk";
+    repo = "buttui";
+    rev = finalAttrs.version;
+    hash = "sha256-092+a/1O3xF1cgH7/p1oeFPw0ENWxqANd+F/Z+wfh40=";
+  };
+
+  buildInputs = [
+    dbus
+    udev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+    alsa-lib
+    pipewire
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    pipewire
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  PKG_CONFIG_PATH = "${dbus.dev}/lib/pkgconfig:";
+
+  cargoHash = "sha256-gMbGVQ7GxfHxLB5/TwxIjCeaQHmreTfFwFht5Sfo1UY=";
+
+  meta = {
+    description = "Terminal UI for buttplug.io compatible devices";
+    homepage = "https://buttui.de/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.luNeder ];
+    inherit (cargo.meta) platforms;
+    mainProgram = "buttui";
+  };
+})
