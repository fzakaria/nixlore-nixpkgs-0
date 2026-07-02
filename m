From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pappl2: init at early alpha
Date: Thu, 02 Jul 2026 19:21:46 +0000
Message-ID: <537916.patch.8f890fb90bf6@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/8f890fb90bf6322f990f527fb2c5f8a34d116082
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pappl2/package.nix | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/pa/pappl2/package.nix

diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
new file mode 100644
index 000000000000..1d801f919f76
--- /dev/null
+++ b/pkgs/by-name/pa/pappl2/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libcups3,
+  avahi,
+  zlib,
+  libjpeg,
+  libpng,
+  libusb1,
+  pam,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pappl";
+  version = "2.0b1-unstable-2026-07-01";
+
+  src = fetchFromGitHub {
+    owner = "nick-linux8";
+    repo = "pappl";
+    rev = "72f5138a00b986d98c0335ad6965d0fa514e530a";
+    hash = "sha256-Zks9RlNis6LW87XfsGnG/lCzErMtCmtbRrY+AOgKDqU=";
+  };
+
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libcups3
+    avahi
+    zlib
+    libjpeg
+    libpng
+    libusb1
+    openssl
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux pam;
+
+  strictDeps = true;
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--with-papplstatedir=/var/lib"
+    "--with-papplsockdir=/run"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ "--disable-libpam" ];
+
+  postFixup = ''
+    pc="$dev/lib/pkgconfig/pappl2.pc"
+    if [ -f "$pc" ]; then
+      # Requires: line exists but is empty — replace it in place
+      sed -i 's/^Requires:[[:space:]]*$/Requires: cups3/' "$pc"
+      echo "patched pappl2.pc:"
+      cat "$pc"
+    fi
+  '';
+
+  meta = {
+    description = "PAPPL printer application framework, built as pappl2 against libcups3";
+    homepage = "https://github.com/michaelrsweet/pappl";
+    license = with lib.licenses; [
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
