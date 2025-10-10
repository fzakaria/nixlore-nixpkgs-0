From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/litestream: fix test by changing grafana host
Date: Fri, 10 Oct 2025 09:22:24 +0000
Message-ID: <450623.patch.7a9291fdb611@nixpkgs.nixlore.dev>
In-Reply-To: <450623@nixpkgs.nixlore.dev>
References: <450623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450623/commits/7a9291fdb611017b78a22e88d524ca5c48af291a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana failed previously with
```
Failed, expected: Running, failure: invalid IP address: localhost
```
---
 nixos/tests/litestream.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
index 1ecf08cf5014..f5a1668c30f2 100644
--- a/nixos/tests/litestream.nix
+++ b/nixos/tests/litestream.nix
@@ -62,7 +62,7 @@
           };
 
           server = {
-            http_addr = "localhost";
+            http_addr = "127.0.0.1";
             http_port = 3000;
           };
 
