From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] nixosTests.ipv6: fix regular expression match conditions
Date: Mon, 04 May 2026 20:33:47 +0000
Message-ID: <516623.patch.76fd8788cd06@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/76fd8788cd067805d52a460c31bd736b2a626a3e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ipv6.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
index 84c585be0ad4..822dece47722 100644
--- a/nixos/tests/ipv6.nix
+++ b/nixos/tests/ipv6.nix
@@ -81,7 +81,11 @@
 
         machine.wait_until_succeeds(f"[ `{cmd} | wc -l` -eq 1 ]")
         output = machine.succeed(cmd)
-        ip = re.search(r"inet6 ([0-9a-f:]{2,})/", output).group(1)
+        matches: re.Match | None = re.search(r"inet6 ([0-9a-f:]{2,})/", output)
+        if matches is None:
+            raise Exception(f"Can't match IP out of output: {output}")
+
+        ip = matches.group(1)
 
         if temporary:
             scope = scope + " temporary"
