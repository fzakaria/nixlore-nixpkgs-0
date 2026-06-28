From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] comlsldd: init at 0-unstable-2026-06-27
Date: Sun, 28 Jun 2026 07:14:08 +0000
Message-ID: <536218.patch.2c10eaa13cac@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/2c10eaa13cac3239a54b755716242925c39c9eb3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comlsldd/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/co/comlsldd/package.nix

diff --git a/pkgs/by-name/co/comlsldd/package.nix b/pkgs/by-name/co/comlsldd/package.nix
new file mode 100644
index 000000000000..9a433a15d475
--- /dev/null
+++ b/pkgs/by-name/co/comlsldd/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  rustPlatform,
+  cmake,
+  dbus,
+  liblsl,
+  pkg-config,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "comlsldd";
+  version = "0-unstable-2026-06-29";
+
+  src = fetchFromCodeberg {
+    owner = "Pandapip1";
+    repo = "comlsldd";
+    rev = "ff049524c883350c42307d00339dabf8dec08951";
+    hash = "sha256-GvKOylQrlDQZ9bw6WIXJBf4Pkrnd3m/hSvnClJKiw3k=";
+  };
+
+  cargoHash = "sha256-HmcG2pzgfZIdBecvDtTnmFPSOr414u5v1PncTvvNO+s=";
+
+  separateDebugInfo = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+  buildInputs = [
+    dbus
+    liblsl
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    homepage = "https://codeberg.org/Pandapip1/comlsldd";
+    description = "COMmon LSL Driver Daemon";
+    mainProgram = "comlsldd";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
+  };
+})
