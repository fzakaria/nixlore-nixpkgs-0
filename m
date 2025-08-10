From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] contracts: allow consumer to be unset
Date: Sun, 10 Aug 2025 13:48:10 +0000
Message-ID: <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/f2f49e34d0deb3383f7c14fbd12c068c9cce4883
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/contracts/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 7d92f245fb04..172ca6743d3a 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -121,12 +121,13 @@ in
               submodule (provider: {
                 options = {
                   consumer = mkOption {
-                    type = interface.config.consumer;
+                    type = lib.types.nullOr interface.config.consumer;
+                    default = null;
                   };
                   input = mkOption {
-                    type = submodule interface.config.input;
+                    type = lib.types.nullOr (submodule interface.config.input);
                     readOnly = true;
-                    default = provider.config.consumer.input;
+                    default = provider.config.consumer.input or null;
                   };
                   output = mkOption {
                     type = submodule interface.config.output;
