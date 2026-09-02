From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/systemd/tpm2: Fix systemd-pcrlogin@.service
Date: Wed, 02 Sep 2026 19:04:00 +0000
Message-ID: <559244.patch.4322ca3c635c@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244/commits/4322ca3c635cb3bce664063ab6c3ddf8888ec4bf
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/tpm2.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
index 3537dab80f13..85418dad0681 100644
--- a/nixos/modules/system/boot/systemd/tpm2.nix
+++ b/nixos/modules/system/boot/systemd/tpm2.nix
@@ -47,6 +47,16 @@
           "systemd-pcrextend@.service"
           "systemd-pcrlogin@.service"
         ];
+        # systemd-pcrlogin@.service will fail if the NvPCR hasn't been
+        # initialized, which is supposed to be done by
+        # systemd-tpm2-setup. But that initialization doesn't happen
+        # without /run/systemd/tpm2-pcr-public-key.pem and
+        # /run/systemd/tpm2-pcr-signature.json. This condition is
+        # added to skip the service when that initialization didn't
+        # happen. TODO: This should really solved somewhere other than
+        # NixOS.
+        systemd.services."systemd-pcrlogin@".unitConfig.ConditionPathExists =
+          "/run/systemd/nvpcr/login.auth";
       }
     )
     (
