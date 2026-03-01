From: "Quinn Edenfield" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmnet-helper: init at v0.12.0
Date: Sun, 01 Mar 2026 22:22:01 +0000
Message-ID: <495633.patch.9357a16da496@nixpkgs.nixlore.dev>
In-Reply-To: <495633@nixpkgs.nixlore.dev>
References: <495633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495633/commits/9357a16da4966971f1c6fda269faa7c4455dd024
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmnet-helper/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/vm/vmnet-helper/package.nix

diff --git a/pkgs/by-name/vm/vmnet-helper/package.nix b/pkgs/by-name/vm/vmnet-helper/package.nix
new file mode 100644
index 000000000000..d980cd37efdb
--- /dev/null
+++ b/pkgs/by-name/vm/vmnet-helper/package.nix
@@ -0,0 +1,54 @@
+{
+  darwin,
+  fetchFromGitHub,
+  gitMinimal,
+  lib,
+  meson,
+  ninja,
+  nix-update-script,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vmnet-helper";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "nirs";
+    repo = "vmnet-helper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pqkikynl5QzcPwKP3KdloZ6W5F8EfZW6arpL5jQOR9w=";
+  };
+
+  nativeBuildInputs = [
+    darwin.sigtool
+    gitMinimal
+    meson
+    ninja
+    (python3.withPackages (
+      ps: with ps; [
+        pyyaml
+        scapy
+      ]
+    ))
+  ];
+
+  postFixup = ''
+    codesign -f --entitlements $src/building/entitlements.plist -s - $out/bin/vmnet-helper
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "High-performance network proxy connecting VMs to macOS vmnet";
+    mainProgram = "vmnet-helper";
+    homepage = "https://github.com/nirs/vmnet-helper";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.quinneden ];
+    platforms = lib.platforms.darwin;
+  };
+})
