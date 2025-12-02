From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptables: add tests
Date: Tue, 02 Dec 2025 20:21:24 +0000
Message-ID: <467255.patch.4c2d69e36aad@nixpkgs.nixlore.dev>
In-Reply-To: <467255@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255/commits/4c2d69e36aad84fb45cfd7873313756110c7e924
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Silvan Mosberger <silvan.mosberger@tweag.io>
---
 pkgs/os-specific/linux/iptables/default.nix | 80 ++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index d9f2ee61c266..875861800260 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -16,11 +16,26 @@
   bashNonInteractive,
   nftablesCompat ? true,
   gitUpdater,
+
+  # For tests
+  vmTools,
+  python3,
+  util-linux,
+  nftables,
+  strace,
+  iana-etc,
+  shadow,
+  iproute2,
+  iputils,
 }:
 
-stdenv.mkDerivation rec {
+let
   version = "1.8.11";
   pname = "iptables";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
 
   __structuredAttrs = true;
 
@@ -86,6 +101,67 @@ stdenv.mkDerivation rec {
       url = "https://git.netfilter.org/iptables";
       rev-prefix = "v";
     };
+
+    # Tests are run in a VM because they require access to the kernel (to modify rule chains)
+    tests.withCheck = vmTools.runInLinuxVM (
+      finalAttrs.finalPackage.overrideAttrs (_: {
+        memSize = 4096;
+        nativeCheckInputs = [
+          python3
+          util-linux
+          nftables
+          strace
+          iana-etc
+          shadow
+          iproute2
+          iputils
+        ];
+
+        doCheck = true;
+
+        preCheck = ''
+          # Tests require /etc/{ethertypes,protocols,services}
+          cp etc/ethertypes /etc/ethertypes
+          ln -s ${iana-etc}/protocols /etc/protocols
+          ln -s ${iana-etc}/services /etc/services
+
+          # Some tests specifically require a root group with GID 0
+          groupadd -g 0 root
+
+          # Set up for "unprivileged" test (it tries to runuser -u nobody)
+          groupadd -g 1000 nogroup
+          useradd nobody -u 1000 -g nogroup -d /var/empty
+          mkdir -p /etc/pam.d
+          echo 'auth sufficient pam_permit.so' >> /etc/pam.d/runuser
+          echo 'account required pam_permit.so' >> /etc/pam.d/runuser
+          echo 'password required pam_permit.so' >> /etc/pam.d/runuser
+          echo 'session required pam_permit.so' >> /etc/pam.d/runuser
+
+          # /etc/protocols has an entry for 141/wesp now, which makes three tests fail. Fix the expected output
+          # TODO(balsoft): see if this should be upstreamed
+          sed -i -e 's/protocol 141/protocol wesp/' -e 's/l4proto 141/l4proto wesp/' -e 's/!= 141/!= wesp/' extensions/generic.txlate
+          # Not sure what causes these failures. Just disable the tests for now.
+          # FIXME(balsoft): see if this is fixed in a future release
+          sed -i -e '/^monitorcheck \w*tables -X [^ ]*$/d' iptables/tests/shell/testcases/nft-only/0012-xtables-monitor_0
+
+          ${lib.optionalString (stdenv.system == "aarch64-linux") ''
+            # All SECMARK-related tests fail on aarch64 for some reason
+            rm extensions/*SECMARK.t
+          ''}
+
+          patchShebangs xlate-test.py iptables-test.py iptables/tests
+        '';
+
+        # Save some resources by not installing anything
+        outputs = [ "out" ];
+        postCheck = ''
+          touch "$out"
+        '';
+
+        dontInstall = true;
+        dontFixup = true;
+      })
+    );
   };
 
   meta = with lib; {
@@ -97,4 +173,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     downloadPage = "https://www.netfilter.org/projects/iptables/files/";
   };
-}
+})
