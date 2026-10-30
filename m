From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qemu_test: enable PCI IPMI on ARM
Date: Fri, 30 Oct 2026 01:57:54 +0000
Message-ID: <580774.patch.8625d2f3a40c@nixpkgs.nixlore.dev>
In-Reply-To: <580774@nixpkgs.nixlore.dev>
References: <580774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580774/commits/8625d2f3a40c7dcede53f2253abbe74be5568fbe
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ARM defaults omit PCI IPMI, needed by the in-band exporter test.

Assisted-by: GPT-6.1-Sol medium
---
 pkgs/by-name/qe/qemu/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..91b5e7aaa72e 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -291,6 +291,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Otherwise tries to ensure /var/run exists.
     sed -i "/install_emptydir(get_option('localstatedir') \/ 'run')/d" \
         qga/meson.build
+  ''
+  + lib.optionalString nixosTestRunner ''
+    # ARM virt has PCI, but its default configuration omits the IPMI interfaces.
+    echo 'CONFIG_PCI_IPMI_KCS=y' >> configs/devices/arm-softmmu/default.mak
   '';
 
   preConfigure = ''
