From: "es-sai-fi" <athousandheavenlycats@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seedfiles: init at 1.7.2
Date: Thu, 10 Sep 2026 04:16:58 +0000
Message-ID: <561807.patch.deec6149fad6@nixpkgs.nixlore.dev>
In-Reply-To: <561807@nixpkgs.nixlore.dev>
References: <561807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561807/commits/deec6149fad6337dc9f0a082680bdd3fc4feac52
X-GitHub-Login: es-sai-fi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seedfiles/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/se/seedfiles/package.nix

diff --git a/pkgs/by-name/se/seedfiles/package.nix b/pkgs/by-name/se/seedfiles/package.nix
new file mode 100644
index 000000000000..e8ee314cfbc9
--- /dev/null
+++ b/pkgs/by-name/se/seedfiles/package.nix
@@ -0,0 +1,49 @@
+{
+  acl,
+  fetchFromCodeberg,
+  lib,
+  libcap,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seedfiles";
+  version = "1.7.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Gardenhouse";
+    repo = "seedfiles";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bnawN7sbRrQ7Tb4QbPd7DgKEvgGefy8jyg3fsH4X914=";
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
+  buildInputs = [ acl ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
+
+  mesonFlags = [
+    "-Ddefault_configs=disabled"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Portable drop-in reimplementation of systemd-tmpfiles";
+    homepage = "https://codeberg.org/Gardenhouse/seedfiles";
+    mainProgram = "seedfiles";
+    maintainers = with lib.maintainers; [ es-sai-fi ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+  };
+})
