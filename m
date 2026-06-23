From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/config-file-option: warn about store exposure
Date: Tue, 23 Jun 2026 16:13:11 +0000
Message-ID: <534637.patch.f35133cc1b33@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/f35133cc1b3349ef3ecb7eeab01d2c3509f1e5cd
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/config-file-option.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/image/config-file-option.nix b/nixos/modules/image/config-file-option.nix
index baf90fdf00d2..91cbf0ee67c2 100644
--- a/nixos/modules/image/config-file-option.nix
+++ b/nixos/modules/image/config-file-option.nix
@@ -18,6 +18,11 @@
       settings the builder default would emit (such as `ec2.efi` or
       `networking.hostId` for ZFS-based EC2 images); otherwise the resulting
       machine may fail to rebuild or boot after `nixos-rebuild`.
+
+      ::: {.warning}
+      The configuration file is copied into the world-readable Nix store;
+      do not include secrets in it.
+      :::
     '';
   };
 }
