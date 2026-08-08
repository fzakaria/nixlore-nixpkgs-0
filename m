From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tpm2: register pkcs11 module with p11-kit
Date: Sat, 08 Aug 2026 23:55:16 +0000
Message-ID: <550647.patch.d8b1dee56d15@nixpkgs.nixlore.dev>
In-Reply-To: <550647@nixpkgs.nixlore.dev>
References: <550647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550647/commits/d8b1dee56d15ca443d277f3d5bbdbe1faccab3ee
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index b7e5bdd98cd6..91344069edf4 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -273,6 +273,23 @@ in
           (lib.getLib cfg.pkcs11.package)
         ];
 
+        # Register the module with p11-kit, so that PKCS#11 consumers going
+        # through the p11-kit proxy (e.g. the OpenSSL pkcs11 engine/provider
+        # from libp11, GnuTLS, Firefox) discover the TPM2 token without
+        # per-application module path configuration.
+        # Upstream ships this registration and installs it into p11-kit's
+        # module config directory, as queried from p11-kit's pkg-config; see
+        # https://github.com/tpm2-software/tpm2-pkcs11/blob/1.10.1/misc/p11-kit/tpm2_pkcs11.module
+        # On NixOS that directory is p11-kit's own immutable store path, so
+        # the file never reaches the p11-kit actually in use. Register the
+        # module in the system config directory instead (/etc/pkcs11, from
+        # p11-kit's --sysconfdir=/etc), which p11-kit reads at runtime.
+        environment.etc."pkcs11/modules/tpm2_pkcs11.module" = lib.mkIf cfg.pkcs11.enable {
+          text = ''
+            module: ${lib.getLib cfg.pkcs11.package}/lib/libtpm2_pkcs11.so
+          '';
+        };
+
         services.udev.extraRules = lib.mkIf cfg.applyUdevRules (udevRules cfg.tssUser cfg.tssGroup);
 
         # Create the tss user and group only if the default value is used
