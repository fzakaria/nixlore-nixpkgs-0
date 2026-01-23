From: "Ben Merritt" <ben@haradion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: patch module to read XKB config
Date: Fri, 23 Jan 2026 21:54:39 +0000
Message-ID: <483195.patch.c50cfdb0ff5a@nixpkgs.nixlore.dev>
In-Reply-To: <483195@nixpkgs.nixlore.dev>
References: <483195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483195/commits/c50cfdb0ff5a69c737bd24dde4789f24c5a39a56
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally, the XKB configuration path would be injected via a user
session, but kmscon doesn't run inside a session.
---
 nixos/modules/services/ttys/kmscon.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 70d3e15e6e36..b715ae0c69b0 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -109,6 +109,10 @@ in
         ''
       ];
 
+      serviceConfig.Environment = optionals cfg.useXkbConfig [
+        "XKB_CONFIG_ROOT=${config.services.xserver.xkb.dir}"
+      ];
+
       restartIfChanged = false;
       aliases = [ "autovt@.service" ];
     };
