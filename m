From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/rabbitmq: fail quickly if service fails to start
Date: Thu, 02 Oct 2025 16:50:29 +0000
Message-ID: <448033.patch.038d146ee6aa@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033/commits/038d146ee6aa79ff33d03ab28635fd9ad2b56a19
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rabbitmq.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
index 94c7bdf49ba5..ab339b95d2ab 100644
--- a/nixos/tests/rabbitmq.nix
+++ b/nixos/tests/rabbitmq.nix
@@ -1,6 +1,6 @@
 # This test runs rabbitmq and checks if rabbitmq is up and running.
 
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 let
   # in real life, you would keep this out of your repo and deploy it to a safe
   # location using safe means.
@@ -40,6 +40,8 @@ in
         ].
       '';
     };
+    systemd.services.rabbitmq.serviceConfig.Restart = lib.mkForce "no";
+
     # Ensure there is sufficient extra disk space for rabbitmq to be happy
     virtualisation.diskSize = 1024;
   };
