From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/tests/portmaster: restart portmaster to test a manual config
Date: Mon, 19 Oct 2026 13:09:42 +0000
Message-ID: <575990.patch.c865f4c78d26@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/c865f4c78d2615ed1ad5bc74420d78ef3e037935
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test wrote a manual config.json and then switched to the same
specialisation again. switch-to-configuration doesn't restart unchanged
units, so preStart never ran and the check that the manual config is
kept always passed. Restart the service instead.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/tests/portmaster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/portmaster.nix b/nixos/tests/portmaster.nix
index 9a45ed5e025f..2369863cb895 100644
--- a/nixos/tests/portmaster.nix
+++ b/nixos/tests/portmaster.nix
@@ -316,7 +316,7 @@ in
       machine.succeed("printf '%s\n' '{\"manual\":true}' > ${stateDir}/config.json")
       machine.succeed("chmod 0600 ${stateDir}/config.json")
 
-      machine.succeed("${unmanaged}/bin/switch-to-configuration test >&2")
+      machine.succeed("systemctl restart portmaster.service")
       machine.wait_for_unit("portmaster.service")
       machine.succeed("test -f ${stateDir}/config.json")
       machine.succeed("jq -e '.manual == true' ${stateDir}/config.json")
