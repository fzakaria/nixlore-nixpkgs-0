From: "heyzec" <61238538+heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Mon, 01 Dec 2025 16:59:11 +0000
Message-ID: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
In-Reply-To: <466876@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876/commits/2ac7ffe8667e3e7ed0a1e45f8f2d0937e2c11a68
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udev-hid-bpf/package.nix | 91 ++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/ud/udev-hid-bpf/package.nix

diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
new file mode 100644
index 000000000000..f386015d5600
--- /dev/null
+++ b/pkgs/by-name/ud/udev-hid-bpf/package.nix
@@ -0,0 +1,91 @@
+{
+  bpftools,
+  clang,
+  elfutils,
+  fetchFromGitLab,
+  lib,
+  libbpf,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  python3Packages,
+  rustPlatform,
+  systemd,
+  zlib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "udev-hid-bpf";
+  version = "2.2.0-20251121";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "libevdev";
+    repo = pname;
+    rev = "${version}";
+    hash = "sha256-zZy0qjwirKYbNKFPt3SoM9993h6jOzfmg9jet/7vJ6U=";
+  };
+
+  cargoHash = "sha256-cf5FLPT581Dy4msM1hdvflN1OHij+sVdZwLHyRRYWw8=";
+
+  nativeBuildInputs = [
+    bpftools
+    clang
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    elfutils
+    libbpf
+    systemd.dev
+    zlib
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    click
+    gitpython
+    pytest
+  ];
+
+  dontUseNinjaBuild = true;
+  dontUseNinjaCheck = true;
+  dontUseNinjaInstall = true;
+
+  # mesonFlags = [
+  #   "-Dprefix=$out"
+  #   "-Dudev-dir=$out/etc"
+  # ];
+
+  patchPhase = ''
+    sed -i '1s|.*|#!${python3}/bin/python3|' tools/generate-hwdb.py
+    sed -i '266s|libbpf\.so|${libbpf}/lib/libbpf.so|' test/btf.py
+  '';
+
+  configurePhase = ''
+    meson setup -Dprefix=$out -Dudevdir=$out/etc build
+  '';
+
+  buildPhase = ''
+    meson compile -C build
+  '';
+
+  installPhase = ''
+    meson install -C build
+  '';
+
+  # Otherwise, clang fails with error: unsupported option '-fzero-call-used-regs=used-gpr' for target 'bpf'
+  hardeningDisable = [
+    "zerocallusedregs"
+  ];
+
+  meta = with lib; {
+    description = "An automatic HID-BPF loader based on udev events written in rust";
+    homepage = "https://gitlab.freedesktop.org/libevdev/udev-hid-bpf";
+    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ heyzec ];
+    platforms = platforms.linux;
+  };
+}
