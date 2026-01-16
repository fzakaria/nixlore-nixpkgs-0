From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/nebula: increase timeout
Date: Fri, 16 Jan 2026 17:43:26 +0000
Message-ID: <480761.patch.e403c206363f@nixpkgs.nixlore.dev>
In-Reply-To: <480761@nixpkgs.nixlore.dev>
References: <480761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480761/commits/e403c206363f254ffd6531fcd91db012a4d024de
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This timeout seems to be a bit tight. Occasionally it causes a test
failure.
---
 nixos/tests/nebula/connectivity.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nebula/connectivity.nix b/nixos/tests/nebula/connectivity.nix
index e58c4668a241..3e96f613b11f 100644
--- a/nixos/tests/nebula/connectivity.nix
+++ b/nixos/tests/nebula/connectivity.nix
@@ -445,8 +445,9 @@ in
       allowAny.fail("ping -c3 -W1 10.0.100.1")
       allowAny.fail("ping -c3 -W1 2001:db8::4")
       ${allowTrafficBetweenV4 "lighthouse" "allowAny"}
-      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
-      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 192.168.1.1", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=15)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=15)
       ${allowTrafficBetweenV6 "lighthouse" "allowAny"}
       ${allowTrafficBetweenV6 "lighthouse" "allowToLighthouse"}
       ${allowTrafficBetweenV6 "allowAny" "allowToLighthouse"}
