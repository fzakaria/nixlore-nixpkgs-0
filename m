From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/jool: fix test
Date: Sun, 17 May 2026 13:30:18 +0000
Message-ID: <521256.patch.0815a6db3e5b@nixpkgs.nixlore.dev>
In-Reply-To: <521256@nixpkgs.nixlore.dev>
References: <521256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521256/commits/0815a6db3e5b6d3d5b2310f6e10e468ee3824a0e
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes issue #520902.
---
 nixos/tests/jool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
index 76076cba6a63..06e8547a1ce8 100644
--- a/nixos/tests/jool.nix
+++ b/nixos/tests/jool.nix
@@ -306,8 +306,8 @@ in
         client.succeed("curl --fail -s http://[64:ff9b::203.0.113.16] | grep -q IPv4!")
 
       with subtest("Router BIB entries are correctly populated"):
-        router.succeed("jool bib display | grep -q 'Dynamic TCP.*2001:db8::8'")
-        router.succeed("jool bib display | grep -q 'Static TCP.*2001:db8::9'")
+        router.succeed("jool bib display --numeric | grep -q 'Dynamic TCP.*2001:db8::8'")
+        router.succeed("jool bib display --numeric | grep -q 'Static TCP.*2001:db8::9'")
 
       with subtest("WAN server can reach the LAN server"):
         homeserver.wait_for_open_port(80)
