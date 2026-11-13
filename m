From: "daanrs" <git@daan.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ecpprog: init at 0-unstable-2024-11-07
Date: Fri, 13 Nov 2026 12:41:22 +0000
Message-ID: <587656.patch.dab051fd2f5a@nixpkgs.nixlore.dev>
In-Reply-To: <587656@nixpkgs.nixlore.dev>
References: <587656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587656/commits/dab051fd2f5a8de0393485de5fe9dcde6fffb5aa
X-GitHub-Login: daanrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecpprog/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ec/ecpprog/package.nix

diff --git a/pkgs/by-name/ec/ecpprog/package.nix b/pkgs/by-name/ec/ecpprog/package.nix
new file mode 100644
index 000000000000..06b7e03c3ae2
--- /dev/null
+++ b/pkgs/by-name/ec/ecpprog/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libftdi1,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ecpprog";
+  version = "0-unstable-2024-11-07";
+
+  src = fetchFromGitHub {
+    owner = "gregdavill";
+    repo = "ecpprog";
+    rev = "1931c3e121f682536a9d80ca1ce1b651c11aef76";
+    hash = "sha256-f7VYcEJe3q/rvDtCTaCvVhvxOIb7swEhAd3+035u/DQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/ecpprog";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libftdi1 ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  # check whether the executable is functional at all
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/ecpprog --help
+  '';
+
+  meta = {
+    description = "Driver for FTDI based JTAG probes to program Lattice ECP5/Nexus FPGAs";
+    homepage = "https://github.com/gregdavill/ecpprog";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.all;
+    mainProgram = "ecpprog";
+    maintainers = [ lib.maintainers.daanrs ];
+  };
+})
