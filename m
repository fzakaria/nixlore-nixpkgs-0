From: "absintheg" <289622555+absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos-firewall-tool: wrap close command
Date: Fri, 06 Nov 2026 11:50:08 +0000
Message-ID: <583983.patch.dc1a8f88c62c@nixpkgs.nixlore.dev>
In-Reply-To: <583983@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983/commits/dc1a8f88c62cdcba85418298f92bfe7b1663a1d7
X-GitHub-Login: absintheg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index d026e66c75c2..76fe69f38e29 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -104,7 +104,7 @@
         ${testOpenPort}
 
         # Close the opened port.
-        nixos-firewall-tool close tcp 80
+        walled.succeed("nixos-firewall-tool close tcp 80")
         attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
       '';
     in
