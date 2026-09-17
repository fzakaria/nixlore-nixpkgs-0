From: "NaCNO" <popply.soma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iwd: load pkcs8_key_parser kernel module
Date: Thu, 17 Sep 2026 09:13:38 +0000
Message-ID: <564146.patch.803de3418e0f@nixpkgs.nixlore.dev>
In-Reply-To: <564146@nixpkgs.nixlore.dev>
References: <564146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564146/commits/803de3418e0fa12a1aee6496c1fac96dcc9bde5f
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

intended behavior of upstream (/etc/modules-load.d/pkcs8.conf)
required for handling private key under EAP-TLS
---
 nixos/modules/services/networking/iwd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 6da0c2ae424c..0269ff552b55 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -83,6 +83,8 @@ in
       linkConfig.NamePolicy = "keep kernel";
     };
 
+    boot.kernelModules = [ "pkcs8_key_parser" ];
+
     systemd.services.iwd = {
       path = [ config.networking.resolvconf.package ];
       wantedBy = [ "multi-user.target" ];
