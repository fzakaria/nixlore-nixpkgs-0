From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vzvm: init at 1.0.0
Date: Tue, 21 Jul 2026 11:33:49 +0000
Message-ID: <544193.patch.746dc8f5399f@nixpkgs.nixlore.dev>
In-Reply-To: <544193@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193/commits/746dc8f5399f9b5e717a9ccea310980b3a952ca5
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vz/vzvm/package.nix | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/vz/vzvm/package.nix

diff --git a/pkgs/by-name/vz/vzvm/package.nix b/pkgs/by-name/vz/vzvm/package.nix
new file mode 100644
index 000000000000..1d977008a91d
--- /dev/null
+++ b/pkgs/by-name/vz/vzvm/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  darwin,
+  swift,
+  swiftPackages,
+  nix-update-script,
+}:
+
+swiftPackages.stdenv.mkDerivation (finalAttrs: {
+  pname = "vzvm";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "applicative-systems";
+    repo = "vzvm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wAozYULlBYelKH5Z35uOWm6nzu9gpMCV6G5WhWL8GKk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/vzvm";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    darwin.sigtool
+    swift
+  ];
+
+  # No external deps: avoids need for swiftpm2nix and `swift build` (network fetches)
+  buildPhase = ''
+    runHook preBuild
+
+    swiftc -O -o vzvm Sources/vzvm/*.swift
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 vzvm $out/bin/vzvm
+
+    runHook postInstall
+  '';
+
+  # Virtualization.framework can't create VMs without this entitlement
+  postFixup = ''
+    codesign --entitlements ${finalAttrs.src}/vzvm/vzvm.entitlements -f -s - $out/bin/vzvm
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal Linux VM monitor built on Apple's Virtualization.framework";
+    longDescription = ''
+      vzvm boots a Linux guest from a kernel and initrd on Apple's
+      Virtualization.framework, configured from a JSON file. It supports
+      Rosetta directory shares for running x86_64 binaries on Apple silicon, and
+      forwards host TCP ports into the guest over vsock, so inbound connections need
+      no guest IP discovery. Highly specialized for use as linux-builder.
+    '';
+    homepage = "https://github.com/applicative-systems/vzvm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tfc ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    mainProgram = "vzvm";
+  };
+})
