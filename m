From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microkit-sdk: init at 2.3.1
Date: Fri, 09 Oct 2026 13:52:11 +0000
Message-ID: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133/commits/acfa8d94bc2a9cba4a3d322fad4bcf9858edbc71
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microkit-sdk/package.nix     | 251 +++++++++++++++++++
 pkgs/by-name/mi/microkit-sdk/sel4-llvm.patch | 105 ++++++++
 2 files changed, 356 insertions(+)
 create mode 100644 pkgs/by-name/mi/microkit-sdk/package.nix
 create mode 100644 pkgs/by-name/mi/microkit-sdk/sel4-llvm.patch

diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
new file mode 100644
index 000000000000..62423399c109
--- /dev/null
+++ b/pkgs/by-name/mi/microkit-sdk/package.nix
@@ -0,0 +1,251 @@
+{
+  lib,
+  stdenv,
+  cargo,
+  cmake,
+  dtc,
+  fetchFromGitHub,
+  fetchpatch2,
+  libxml2,
+  llvmPackages,
+  makeWrapper,
+  ninja,
+  nukeReferences,
+  pandoc,
+  python312,
+  qemu,
+  rustc,
+  rustPlatform,
+  symlinkJoin,
+  texliveSmall,
+
+  # Empty lists select all upstream boards/configurations.
+  microkitBoards ? [ ],
+  microkitConfigs ? [ ],
+}:
+
+let
+  llvmTools = with llvmPackages; [
+    clang-unwrapped
+    lld
+    llvm
+  ];
+
+  # The bare-metal initialiser needs the Rust sources to build core and alloc.
+  sysroot = symlinkJoin {
+    name = "microkit-rust-sysroot";
+    paths = [ rustc.unwrapped ];
+    postBuild = ''
+      mkdir -p "$out/lib/rustlib/src/rust"
+      ln -s ${rustPlatform.rustLibSrc} "$out/lib/rustlib/src/rust/library"
+    '';
+  };
+
+  python = python312.withPackages (
+    ps: with ps; [
+      autopep8
+      jinja2
+      jsonschema
+      lxml
+      ply
+      pyaml
+      pyfdt
+      setuptools
+    ]
+  );
+
+  tex = texliveSmall.withPackages (
+    ps: with ps; [
+      enumitem
+      environ
+      fancyvrb
+      fontaxes
+      isodate
+      parskip
+      pdfcol
+      roboto
+      sfmath
+      substr
+      tcolorbox
+      titlesec
+    ]
+  );
+
+  sdkFlags = [
+    "--sel4=seL4"
+    "--llvm"
+    "--skip-tar"
+    "--tool-target-triple=${stdenv.hostPlatform.rust.rustcTarget}"
+  ]
+  ++ lib.optional (microkitBoards != [ ]) "--boards=${lib.concatStringsSep "," microkitBoards}"
+  ++ lib.optional (microkitConfigs != [ ]) "--configs=${lib.concatStringsSep "," microkitConfigs}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "microkit-sdk";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "seL4";
+    repo = "microkit";
+    tag = finalAttrs.version;
+    hash = "sha256-fBA6iyHMeq7usQ1SoqmZh8eHrKFAEYa1Yzr5PlaGWQ8=";
+  };
+
+  # seL4 16.0.0, paired with Microkit 2.3.1 in the upstream release manifest:
+  # https://github.com/seL4/microkit-manifest/blob/62206754f47f485aa5ad1604808463bb26fd53d9/default.xml
+  sel4Src = fetchFromGitHub {
+    owner = "seL4";
+    repo = "seL4";
+    rev = "6e7c3b733d296cfd88d5fbf635c96e447a882374";
+    hash = "sha256-j2OSvxU95t+4wXoUiv4WC49b68ibq4nY2ICSo/33RWg=";
+  };
+
+  patches = [
+    # Support the PLIC device tree node name used by recent QEMU versions.
+    (fetchpatch2 {
+      name = "sel4-qemu-plic-node-name.patch";
+      url = "https://github.com/seL4/seL4/commit/c6ce4d2a0c334cc9365b2cc41ff0126d75c0ea3c.patch?full_index=1";
+      stripLen = 1;
+      extraPrefix = "seL4/";
+      hash = "sha256-9icfdkgj3Aro3wgAqyNPhWDcWUZ4VVTVQ29b5JTu13s=";
+    })
+    # Fixes `at least one side of the expression must be absolute` error.
+    ./sel4-llvm.patch
+  ];
+
+  # The PLIC fix was written after upstream changed CMake indentation.
+  patchFlags = [
+    "-p1"
+    "-l"
+  ];
+
+  # out: complete SDK, doc: manual.
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  cargoHash = "sha256-tA/jFH0O/lroAjhihp58nNfsWTClJxTnkxJydKl9jDA=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = finalAttrs.cargoHash;
+  };
+
+  nativeBuildInputs = [
+    cargo
+    cmake
+    dtc
+    libxml2
+    makeWrapper
+    ninja
+    nukeReferences
+    pandoc
+    python
+    # seL4 extracts device trees for its QEMU platforms during configuration.
+    qemu
+    (rustc.override { inherit sysroot; })
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    tex
+  ]
+  ++ llvmTools;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Preserve DWARF and the ELF symbols used by the image builder.
+  dontStrip = true;
+  dontPatchELF = true;
+  dontUseCmakeConfigure = true;
+
+  disallowedReferences = [
+    sysroot
+    (lib.getLib llvmPackages.clang-unwrapped)
+  ]
+  ++ llvmTools;
+
+  # Keep Rust source paths from retaining the host toolchain.
+  env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
+    "--remap-path-prefix=${sysroot}=/rustc";
+
+  prePatch = ''
+    cp -r ${finalAttrs.sel4Src} seL4
+    chmod -R u+w seL4
+
+    # Include the dependencies needed by -Z build-std for the initialiser.
+    cp -rsn ${rustPlatform.rustVendorSrc}/* "$cargoDepsCopy/source-registry-0/"
+  '';
+
+  postPatch = ''
+    patchShebangs seL4
+
+    substituteInPlace build_sdk.py \
+      --replace-fail '-p initialiser' '-p initialiser -Z build-std=core,alloc' \
+      --replace-fail 'RUSTC_BOOTSTRAP=1' 'RUSTC_BOOTSTRAP=1 BINDGEN_EXTRA_CLANG_ARGS=-nostdlibinc'
+
+    # Use LLD when CMake links through Clang, including on Darwin.
+    echo 'set(CMAKE_EXE_LINKER_FLAGS_INIT "-fuse-ld=lld")' >> seL4/llvm.cmake
+
+    # Exclude host headers and keep Clang's resource headers out of the closure.
+    substituteInPlace loader/Makefile monitor/Makefile libmicrokit/Makefile \
+      --replace-fail '-ffreestanding' \
+        '-ffreestanding -nostdlibinc -fdebug-prefix-map=${lib.getLib llvmPackages.clang-unwrapped}=/clang'
+
+    substituteInPlace loader/src/uart.c \
+      --replace-fail 'void uart_init()' 'void uart_init(void)'
+
+    # UP builds use the CPU tables only in compile-time size assertions.
+    substituteInPlace loader/Makefile \
+      --replace-fail '-Wnested-externs' '-Wnested-externs -Wno-unneeded-internal-declaration'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 build_sdk.py ${lib.escapeShellArgs sdkFlags}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    sdk="release/microkit-sdk-${finalAttrs.version}"
+    mkdir -p "$out/bin" "$out/lib"
+
+    mv "$sdk/doc" "$doc"
+    mv "$sdk" "$out/lib/microkit"
+
+    makeWrapper "$out/lib/microkit/bin/microkit" "$out/bin/microkit" \
+      --set-default MICROKIT_SDK "$out/lib/microkit"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Remove absolute store paths while preserving DWARF and ELF symbols.
+    nuke-refs "$out"/lib/microkit/board/*/*/{elf/*.elf,lib/*.a}
+  '';
+
+  meta = {
+    description = "A simple operating system framework for the seL4 microkernel";
+    homepage = "https://docs.sel4.systems/projects/microkit/";
+    changelog = "https://docs.sel4.systems/releases/microkit/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      r4v3n6101
+      wucke13
+    ];
+    license = with lib.licenses; [
+      bsd2
+      cc-by-sa-40
+      gpl2Only
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "microkit";
+    outputsToInstall = [ "out" ];
+  };
+})
diff --git a/pkgs/by-name/mi/microkit-sdk/sel4-llvm.patch b/pkgs/by-name/mi/microkit-sdk/sel4-llvm.patch
new file mode 100644
index 000000000000..c9b7f25d9a5b
--- /dev/null
+++ b/pkgs/by-name/mi/microkit-sdk/sel4-llvm.patch
@@ -0,0 +1,105 @@
+Support the integrated LLVM assembler and LLD for the x86 kernel.
+
+Custom assembly sections need explicit ELF flags; LLD also requires absolute
+addresses for bitwise operations in linker-script expressions.
+
+--- a/seL4/src/arch/x86/64/head.S
++++ b/seL4/src/arch/x86/64/head.S
+@@ -27,9 +27,9 @@
+ #define IA32_EFER_MSR 0xC0000080
+ #define IA32_APIC_BASE_MSR 0x01B
+ #define APIC_ID_OFFSET 0x020
+
+-.section .phys.text
++.section .phys.text, "ax", @progbits
+
+ .code32
+
+ BEGIN_FUNC(print_string)
+@@ -305,9 +305,9 @@
+     jmp *%rax
+ END_FUNC(_start64)
+
+
+-.section .phys.data
++.section .phys.data, "aw", @progbits
+ .align 16
+ _gdt64:
+     .quad 0x0000000000000000
+     .word   0
+@@ -327,14 +327,14 @@
+ _gdt64_ptr:
+     .word (3 * 8) - 1
+     .long _gdt64
+
+-.section .phys.bss
++.section .phys.bss, "aw", @nobits
+ .align 4096
+ _boot_pd:
+     .fill 16384
+
+-.section .boot.text
++.section .boot.text, "ax", @progbits
+
+ BEGIN_FUNC(_entry_64)
+     /* Update our stack pointer. */
+     movq $0xffffffff80000000, %rax
+@@ -352,9 +352,9 @@
+     push %rax
+     jmp boot_sys
+ END_FUNC(_entry_64)
+
+-.section .phys.text
++.section .phys.text, "ax", @progbits
+
+ #ifdef ENABLE_SMP_SUPPORT
+
+ BEGIN_FUNC(boot_cpu_start)
+@@ -414,9 +414,9 @@
+
+ .global boot_cpu_end
+ boot_cpu_end:
+
+-.section .boot.text
++.section .boot.text, "ax", @progbits
+
+ BEGIN_FUNC(_entry_ap64)
+     /* Get the index of this cpu. */
+     movq smp_aps_index, %rcx
+--- a/seL4/src/arch/x86/multiboot.S
++++ b/seL4/src/arch/x86/multiboot.S
+@@ -40,9 +40,9 @@
+ #ifndef CONFIG_MULTIBOOT_GRAPHICS_MODE_DEPTH
+ #define CONFIG_MULTIBOOT_GRAPHICS_MODE_DEPTH 0
+ #endif
+
+-.section .mbh
++.section .mbh, "a", @progbits
+ #ifdef CONFIG_MULTIBOOT1_HEADER
+     /* MultiBoot header */
+     .align  4
+     .long   MULTIBOOT_HEADER_MAGIC; /*magic*/
+--- a/seL4/src/plat/pc99/linker.lds
++++ b/seL4/src/plat/pc99/linker.lds
+@@ -57,9 +57,9 @@
+         *(.phys.bss)
+     } :phys
+
+     . = ALIGN(4K) + KERNEL_OFFSET;
+-    . = . + ((ADDR(.phys) + SIZEOF(.phys)) & (4K - 1));
++    . = . + (ABSOLUTE(ADDR(.phys) + SIZEOF(.phys)) & (4K - 1));
+     .boot . : AT(ADDR(.boot) - KERNEL_OFFSET)
+     {
+         *(.boot.text)
+         *(.boot.data)
+@@ -83,9 +83,9 @@
+
+     ki_boot_end = .;
+     ki_skim_start = .;
+
+-    . = . + ((ADDR(.boot) + SIZEOF(.boot)) & (8K - 1));
++    . = . + (ABSOLUTE(ADDR(.boot) + SIZEOF(.boot)) & (8K - 1));
+
+
+
+     .text . : AT(ADDR(.text) - KERNEL_OFFSET)
