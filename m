From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblhdcv5: init at 0.1.0
Date: Wed, 07 Oct 2026 01:22:38 +0000
Message-ID: <571134.patch.1ce3ffb35cc1@nixpkgs.nixlore.dev>
In-Reply-To: <571134@nixpkgs.nixlore.dev>
References: <571134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571134/commits/1ce3ffb35cc14dd137319ff563ae801d826e1ef9
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblhdcv5/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/liblhdcv5/package.nix

diff --git a/pkgs/by-name/li/liblhdcv5/package.nix b/pkgs/by-name/li/liblhdcv5/package.nix
new file mode 100644
index 000000000000..d0b42146c06c
--- /dev/null
+++ b/pkgs/by-name/li/liblhdcv5/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cargo,
+  rustc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblhdcv5";
+  version = "0.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DBeidachazi";
+    repo = "liblhdcv5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ba2/zfcfmP0SRE7lYUOeEOcq3d8kXJeXdzhmFTMnwNI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-vnNZ6gTW5zWEPpegBEu/8Jt1edZKJ/PhPT0XI664Ub8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  meta = {
+    homepage = "https://github.com/DBeidachazi/liblhdcv5";
+    description = "Native Linux build wrapper for the AOSP LHDC v5 encoder";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.imurx ];
+    platforms = lib.platforms.linux;
+  };
+})
