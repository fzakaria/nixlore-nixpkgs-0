From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.nginx-http3: fix test
Date: Tue, 25 Nov 2025 18:12:27 +0000
Message-ID: <465011.patch.a4579260189f@nixpkgs.nixlore.dev>
In-Reply-To: <465011@nixpkgs.nixlore.dev>
References: <465011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465011/commits/a4579260189f79812feda21d1818d8cd632a2114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The network-online.target was never configured for the client.

(cherry picked from commit 97d904551fd50a5a5d8b22989e682a48e3131b9f)
---
 nixos/tests/nginx-http3.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index 4545c77b293c..17c3d215f029 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -90,7 +90,6 @@ builtins.listToAttrs (
 
           server.wait_for_unit("nginx")
           server.wait_for_open_port(443)
-          client.wait_for_unit("network-online.target")
 
           # Check http connections
           client.succeed("curl --verbose --http3-only https://acme.test | grep 'Hello World!'")
