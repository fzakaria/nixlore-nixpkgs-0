From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] qubes-seabios: init at 4.2.0
Date: Wed, 11 Sep 2024 15:55:42 +0000
Message-ID: <341215.patch.8499a247169a@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/8499a247169a696389b85a0a3ff8944bb9f2e45e
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-seabios/package.nix | 68 +++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-seabios/package.nix

diff --git a/pkgs/by-name/qu/qubes-seabios/package.nix b/pkgs/by-name/qu/qubes-seabios/package.nix
new file mode 100644
index 000000000000..56ee2c823285
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-seabios/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  seabios,
+}:
+let
+  inherit (lib) concatStringsSep map;
+
+  version = "4.2.0";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-seabios";
+    rev = "refs/tags/R${version}";
+    hash = "sha256-KEvdQ0VLJSnLRNuzMBWY0LFp9CN1EKq3K2v8Ud/vojc=";
+  };
+  mkBios = {
+    config,
+    target ? "",
+    outBin,
+    name,
+  }: stdenv.mkDerivation {
+    inherit version;
+    src = seabios.src;
+    pname = "qubes-seabios-${name}";
+
+    nativeBuildInputs = [
+      python3
+    ];
+    buildPhase = ''
+      mkdir binaries
+
+      cp ${src}/${config} .config
+      make oldnoconfig
+      make V=1 ${target}
+    '';
+    installPhase = ''
+      mkdir $out
+      ls out
+      cp out/${outBin} $out/${name}
+    '';
+  };
+  mkVgaBios = name: mkBios {config="config.vga-${name}"; outBin = "vgabios.bin"; name = "vgabios-${name}.bin"; target = "out/vgabios.bin";};
+  # For me the build is breaking if trying to build all packages in the same derivation,
+  # they are conflicting somehow. Building everything by itself, and then combining into a single dir.
+  seabioses = concatStringsSep "," [
+    (mkBios {config = "config.seabios-128k"; outBin = "bios.bin"; name = "bios.bin";})
+    (mkBios {config = "config.seabios-256k"; outBin = "bios.bin"; name = "bios-256k.bin";})
+    (mkBios {config = "config.csm"; outBin = "Csm16.bin"; name = "bios-csm.bin";})
+    (mkBios {config = "config.coreboot"; outBin = "bios.bin.elf"; name = "bios-coreboot.bin";})
+    (mkBios {config = "config.seabios-microvm"; outBin = "bios.bin"; name = "bios-microvm.bin";})
+  ];
+  # Probably we don't need all of those... Building for completeness.
+  seavgabioses = concatStringsSep "," (map mkVgaBios ["bochs-display" "cirrus" "isavga" "qxl" "stdvga" "ramfb" "vmware" "virtio" "ati"]);
+
+in
+stdenvNoCC.mkDerivation {
+  name = "qubes-seabios";
+  inherit version;
+  unpackPhase = "true";
+  installPhase = ''
+    mkdir -p $out/share/{seabios,seavgabios}
+    cp {${seabioses}}/*.bin $out/share/seabios
+    cp {${seavgabioses}}/*.bin $out/share/seavgabios
+  '';
+}
