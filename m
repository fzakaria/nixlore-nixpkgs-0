From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix config type
Date: Tue, 25 Nov 2025 04:41:38 +0000
Message-ID: <464800.patch.3acbdb50c36c@nixpkgs.nixlore.dev>
In-Reply-To: <464800@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800/commits/3acbdb50c36cabc2f763c24cc5b89bb0d527500c
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 8bfcbf400376..0b62434ec1eb 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -79,7 +79,7 @@ in
     system = {
       defaultChannels = mkOption {
         internal = true;
-        type = types.str;
+        type = types.listOf types.str;
         default = [
           "https://channels.nixos.org/nixos-unstable nixos"
         ];
