From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: include xenfv patch
Date: Sun, 16 Aug 2026 10:15:26 +0000
Message-ID: <553275.patch.d76ba8a38920@nixpkgs.nixlore.dev>
In-Reply-To: <553275@nixpkgs.nixlore.dev>
References: <553275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553275/commits/d76ba8a38920fc6ea57857ef6a12509ac64b267a
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xenfv is a deprecated alias that was removed in QEMU 11.
It is still used by some Xen toolstacks, so we have to keep it.

Original patch:
Signed-off-by: Dario Faggioli
Reviewed-by: Philippe Mathieu-Daudé
Reviewed-by: Daniel P. Berrangé
Acked-by: Stefano Stabellini

This addition into Nixpkgs:
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/qe/qemu/package.nix |  3 ++-
 pkgs/by-name/qe/qemu/xenfv.patch | 12 ++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/qe/qemu/xenfv.patch

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 508b5e5503d8..04fb38473a9c 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -287,7 +287,8 @@ stdenv.mkDerivation (finalAttrs: {
     # https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg08469.html
     ./fix-tls-tests-without-tasn1.patch
   ]
-  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
+  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
+  ++ lib.optional xenSupport ./xenfv.patch;
 
   postPatch = ''
     # Otherwise tries to ensure /var/run exists.
diff --git a/pkgs/by-name/qe/qemu/xenfv.patch b/pkgs/by-name/qe/qemu/xenfv.patch
new file mode 100644
index 000000000000..9cdb7b7aaf30
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/xenfv.patch
@@ -0,0 +1,12 @@
+diff --git a/hw/i386/pc_piix.c b/hw/i386/pc_piix.c
+index 82457bdb16..0a911ce59e 100644
+--- a/hw/i386/pc_piix.c
++++ b/hw/i386/pc_piix.c
+@@ -658,6 +658,7 @@ static void xenfv_machine_4_2_options(MachineClass *m)
+  {
+  pc_i440fx_machine_4_2_options(m);
+  m->desc = "Xen Fully-virtualized PC";
++m->alias = "xenfv";
+  m->max_cpus = HVM_MAX_VCPUS;
+  m->default_machine_opts = "accel=xen,suppress-vmdesc=on";
+  }
