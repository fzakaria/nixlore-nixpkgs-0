From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/duplicity: use `programs.ssh.hosts` instead of `extraConfig`
Date: Mon, 05 Oct 2026 04:19:12 +0000
Message-ID: <570368.patch.3d8a6465d3e5@nixpkgs.nixlore.dev>
In-Reply-To: <570368@nixpkgs.nixlore.dev>
References: <570368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570368/commits/3d8a6465d3e5a207535ce5ca3ba3c390b87abcb1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exercises the new structured option with a real SSH connection in this
integration test's `scp://` backup, instead of a hand-written `Host`
block in `extraConfig`.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 nixos/tests/duplicity.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/duplicity.nix b/nixos/tests/duplicity.nix
index 6f5b2bdf44a7..0b39cd6ec83a 100644
--- a/nixos/tests/duplicity.nix
+++ b/nixos/tests/duplicity.nix
@@ -40,10 +40,10 @@ in
           hostNames = [ "server" ];
           publicKey = snakeOilPublicKey;
         };
-        extraConfig = ''
-          Host server
-            IdentityFile ${snakeOilEd25519PrivateKey}
-        '';
+        hosts.server = {
+          order = 100;
+          IdentityFile = toString snakeOilEd25519PrivateKey;
+        };
       };
 
       services.duplicity = {
