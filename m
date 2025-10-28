From: "readf0x" <davis.a.forsythe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Tue, 28 Oct 2025 21:01:46 +0000
Message-ID: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
In-Reply-To: <456583@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583/commits/5f4796e60ee1df1420f54d9f7a0d0009e0da0e61
X-GitHub-Login: Readf0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-shimeji/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-shimeji/package.nix

diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
new file mode 100644
index 000000000000..ef6ca67471f2
--- /dev/null
+++ b/pkgs/by-name/wl/wl-shimeji/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  which,
+  python3,
+  wayland,
+  wayland-scanner,
+  wayland-protocols,
+  libarchive,
+  uthash,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wl-shimeji";
+  version = "0.0.2-unstable-2025-10-28";
+
+  src = fetchFromGitHub {
+    owner = "CluelessCatBurger";
+    repo = "wl_shimeji";
+    rev = "bf0150a313c3df271d249d3e14a17b48193f67e8";
+    hash = "sha256-ag3MHyyfo+2yZxPSBZgBsVZ4a6nLSv1KMUcYS34lIiM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+    python3
+  ];
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayland-scanner
+    uthash
+    libarchive
+    (python3.withPackages (ps: [ ps.pillow ]))
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  postPatch = ''
+    substituteInPlace systemd/wl_shimeji.service \
+      --replace-fail "/usr/bin" "$out"
+  '';
+
+  meta = {
+    description = "Shimeji reimplementation for Wayland in C";
+    homepage = "https://github.com/CluelessCatBurger/wl_shimeji/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ readf0x ];
+    platforms = lib.platforms.linux;
+  };
+})
