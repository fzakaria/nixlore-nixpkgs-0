From: "n0099" <n@n0099.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhparams: mark service `${name}` requires `dhparams-gen-${name}`
Date: Mon, 20 Oct 2025 12:27:57 +0000
Message-ID: <453845.patch.851a6aafc3d5@nixpkgs.nixlore.dev>
In-Reply-To: <453845@nixpkgs.nixlore.dev>
References: <453845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453845/commits/851a6aafc3d5d39965f4b4c93229deedcedb936b
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can prevent someone delete the generated file in `/var/lib/dhparams/${name}.pem`
and the `${name}.service` will still be happy to start
without starting `dhparams-gen-${name}` to re-generate the deleted file.
---
 nixos/modules/security/dhparams.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
index ed00c3ada42f..d456fa21e74d 100644
--- a/nixos/modules/security/dhparams.nix
+++ b/nixos/modules/security/dhparams.nix
@@ -194,6 +194,7 @@ in
         description = "Generate Diffie-Hellman Parameters for ${name}";
         after = [ "dhparams-init.service" ];
         before = [ "${name}.service" ];
+        requiredBy = [ "${name}.service" ];
         wantedBy = [ "multi-user.target" ];
         unitConfig.ConditionPathExists = "!${path}";
         serviceConfig.Type = "oneshot";
