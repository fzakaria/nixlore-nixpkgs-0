From: "John Soo" <johh.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] nixos/sssd: assert that nscd is enabled
Date: Wed, 06 May 2026 22:22:39 +0000
Message-ID: <517462.patch.a542c7ae2dde@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/a542c7ae2ddec54dde889e0eb71f6847f4013021
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the configuration assumes nscd.conf exists and nss is configured
---
 nixos/modules/services/misc/sssd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 05351a040916..b99b976383cf 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -124,6 +124,10 @@ in
           assertion = lib.xor (cfg.settings != { }) (cfg.config != "");
           message = "services.sssd.settings and services.sssd.config are mutually exclusive";
         }
+        {
+          assertion = config.services.nscd.enable;
+          message = "sssd currently relies on nscd";
+        }
       ];
 
       # For `sssctl` to work.
