From: "NaCNO" <popply.soma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iwd: load pkcs8_key_parser kernel module
Date: Wed, 25 Nov 2026 16:41:10 +0000
Message-ID: <593153.patch.67111de266e7@nixpkgs.nixlore.dev>
In-Reply-To: <593153@nixpkgs.nixlore.dev>
References: <593153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593153/commits/67111de266e72e4e1dd4c1a0d7ac838ec6e8429d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

intended behavior of upstream (/etc/modules-load.d/pkcs8.conf)
required for handling private key under EAP-TLS

(cherry picked from commit 803de3418e0fa12a1aee6496c1fac96dcc9bde5f)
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
