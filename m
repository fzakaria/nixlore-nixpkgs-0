From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: fix PAM session class
Date: Thu, 04 Jun 2026 19:49:44 +0000
Message-ID: <528098.patch.38f1b126e503@nixpkgs.nixlore.dev>
In-Reply-To: <528098@nixpkgs.nixlore.dev>
References: <528098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528098/commits/38f1b126e503ea9cb647fadc89b7a5508ee04a3a
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #528069.

The PAM configuration upstream registers the session class as "greeter."
This is incorrect; although `kmscon` starts `login`, it becomes a user
session after that.
---
 nixos/modules/services/ttys/kmscon.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 931fac1123c6..e2d4307a423b 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -236,10 +236,6 @@ in
             name = "systemd";
             control = "optional";
             modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
-            settings = {
-              type = "tty";
-              class = "greeter";
-            };
           }
         ];
       };
