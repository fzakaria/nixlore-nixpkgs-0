From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microkit: init at 2.3.1
Date: Thu, 03 Sep 2026 16:50:11 +0000
Message-ID: <559590.patch.cc623d4702e7@nixpkgs.nixlore.dev>
In-Reply-To: <559590@nixpkgs.nixlore.dev>
References: <559590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559590/commits/cc623d4702e7f97fbedd678c7ed1b839e9f99054
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microkit/package.nix | 91 ++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/mi/microkit/package.nix

diff --git a/pkgs/by-name/mi/microkit/package.nix b/pkgs/by-name/mi/microkit/package.nix
new file mode 100644
index 000000000000..dfa37c846500
--- /dev/null
+++ b/pkgs/by-name/mi/microkit/package.nix
@@ -0,0 +1,91 @@
+{
+  fetchurl,
+  lib,
+  stdenvNoCC,
+}:
+
+let
+  version = "2.3.1";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://github.com/seL4/microkit/releases/download/${version}/microkit-sdk-${version}-linux-x86-64.tar.gz";
+      hash = "sha256-sbKFuHhdt1V+um0GZd1Pvy8mXqXAs51vka49zEPSxCQ=";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/seL4/microkit/releases/download/${version}/microkit-sdk-${version}-linux-aarch64.tar.gz";
+      hash = "sha256-l5VT8ojo4sCZ2uj77IbL4s/aLKAG7jbegjRknW0ju+4=";
+    };
+  };
+
+  source =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "microkit: unsupported platform ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "microkit";
+  inherit version;
+
+  src = fetchurl {
+    inherit (source) url hash;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # bin/microkit is a static-pie executable. The ELF files under board/ are
+  # inputs the tool reads symbols from, not executables of this package.
+  dontPatchELF = true;
+  dontStrip = true;
+
+  # The SDK is used as one tree: build systems point MICROKIT_SDK at its root
+  # and reach board/<board>/<config>/{include,lib,elf} from there.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r . $out/
+    chmod +x $out/bin/microkit
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/microkit --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "SDK for the seL4 Microkit operating system framework";
+    longDescription = ''
+      The seL4 Microkit is a framework for writing statically structured
+      systems on the seL4 microkernel. The SDK contains the microkit tool,
+      which turns a system description and a set of ELF files into a bootable
+      image, along with the seL4 kernel, libmicrokit and the linker scripts
+      for every supported board and build configuration.
+
+      Build systems locate the rest of the SDK through the MICROKIT_SDK
+      environment variable, which should point at this package's root.
+    '';
+    homepage = "https://docs.sel4.systems/projects/microkit/";
+    changelog = "https://github.com/seL4/microkit/releases/tag/${finalAttrs.version}";
+    # The SDK bundles the seL4 kernel (sel4.elf, GPL-2.0-only), the BSD-2-Clause
+    # user-level code and headers, and CC-BY-SA-4.0 documentation.
+    license = with lib.licenses; [
+      bsd2
+      cc-by-sa-40
+      gpl2Only
+    ];
+    mainProgram = "microkit";
+    maintainers = with lib.maintainers; [
+      conao3
+      wucke13
+    ];
+    platforms = lib.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
