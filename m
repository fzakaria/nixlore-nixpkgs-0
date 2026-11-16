From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.test-thing: init at 0.4.0
Date: Mon, 16 Nov 2026 22:13:37 +0000
Message-ID: <589203.patch.cfa4b6f9f826@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203/commits/cfa4b6f9f8263044b6eb59652b078415d48ba49e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is Allison Karlitskaya's VM runner.
https://cfp.all-systems-go.io/all-systems-go-2025/talk/MLTTHW/

It boots a stock "cloud" image and drives it entirely from the outside
using:

- systemd credentials over SMBIOS type 11 OEM strings
- boot completion arrives as a sd_notify message over AF_VSOCK
- commands are run over SSH through a AF_VSOCK listener

There's no cloud-init, no guest agent, no network configuration required
in the guest. Vanilla systemd.

The Lix project is planning to use it to improve testing on non-NixOS
distribution and present this as an alternative model for VM test
frameworks than the NixOS's one.

Classical packaging cleanups: FHS paths, upstream test suite using the
network.

The vendored workarounds and the VM Image API document are installed as
package data.

Once I have some time, I will try to talk with upstream to clean this
further.
---
 .../python-modules/test-thing/default.nix     | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/test-thing/default.nix

diff --git a/pkgs/development/python-modules/test-thing/default.nix b/pkgs/development/python-modules/test-thing/default.nix
new file mode 100644
index 000000000000..ff48ffaae5b2
--- /dev/null
+++ b/pkgs/development/python-modules/test-thing/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  flit-core,
+  OVMF,
+  coreutils,
+  systemd,
+  testers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "test-thing";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "lis";
+    repo = "test.thing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+m/2a0HEJtpPuYyHSeswSh7FnXLjEMbg6re4+bfd4Sk=";
+  };
+
+  build-system = [ flit-core ];
+
+  postPatch = ''
+    substituteInPlace testthing.py \
+      --replace-fail \
+        '"/usr/share/OVMF/OVMF_CODE.fd",' \
+        '"${OVMF.fd}/FV/OVMF.fd",' \
+      --replace-fail \
+        '"/usr/share/ovmf/OVMF.fd",' \
+        '"${OVMF.fd}/FV/OVMF.fd",' \
+      --replace-fail \
+        '"/usr/share/edk2/x64/OVMF.4m.fd",' \
+        '"${OVMF.fd}/FV/OVMF.fd",' \
+      --replace-fail \
+        '"/usr/lib/systemd/systemd-ssh-proxy vsock-mux/{port} 22"' \
+        '"${systemd}/lib/systemd/systemd-ssh-proxy vsock-mux/{port} 22"' \
+      --replace-fail \
+        'socket,id=vsock,reconnect=0,path=' \
+        'socket,id=vsock,path=' \
+      --replace-fail \
+        '"KnownHostsCommand": "/bin/echo %H %t %K",' \
+        '"KnownHostsCommand": "${coreutils}/bin/echo %H %t %K",'
+  '';
+
+  # The upstream test suite downloads a cloud image and needs networking, so it
+  # cannot run in the Nix build sandbox.
+  doCheck = false;
+
+  pythonImportsCheck = [ "testthing" ];
+
+  postInstall = ''
+    mkdir -p $out/share/doc/test-thing
+    cp doc/VirtualMachineAPI.md $out/share/doc/test-thing/
+    cp -r workarounds $out/share/test-thing-workarounds
+  '';
+
+  # `tt` has no --version flag (upstream exposes __version__ only from Python).
+  passthru.tests.cli = testers.runCommand {
+    name = "test-thing-cli";
+    nativeBuildInputs = [ finalAttrs.finalPackage ];
+    script = ''
+      tt --help
+
+      testthing=$(python3 -c 'import testthing; print(testthing.__file__)')
+      grep -qF '${OVMF.fd}/FV/OVMF.fd' "$testthing"
+      grep -qF '${systemd}/lib/systemd/systemd-ssh-proxy' "$testthing"
+      ! grep -qF '"/usr/share/OVMF' "$testthing"
+      ! grep -qF '"/usr/lib/systemd/systemd-ssh-proxy' "$testthing"
+
+      python3 -c 'import testthing; assert testthing.__version__ == "${finalAttrs.version}"'
+
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "Simple modern virtual machine runner";
+    longDescription = ''
+      A single-file Python runner that boots stock cloud images and drives them
+      from the outside over SSH via virtio-vsock, using systemd credentials
+      passed through SMBIOS OEM strings. No cloud-init and no guest agent are required.
+
+      The guest must satisfy `doc/VirtualMachineAPI.md` from the source tree.
+    '';
+    homepage = "https://codeberg.org/lis/test.thing";
+    changelog = "https://codeberg.org/lis/test.thing/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.raitobezarius ];
+    mainProgram = "tt";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e63f1f15e9b0..626be51ab45d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20887,6 +20887,10 @@ self: super: with self; {
 
   test-results-parser = callPackage ../development/python-modules/test-results-parser { };
 
+  test-thing = callPackage ../development/python-modules/test-thing {
+    inherit (pkgs) systemd;
+  };
+
   test-tube = callPackage ../development/python-modules/test-tube { };
 
   test2ref = callPackage ../development/python-modules/test2ref { };
