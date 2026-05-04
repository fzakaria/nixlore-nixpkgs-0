From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] !fixup container nix.enable = true
Date: Mon, 04 May 2026 21:31:46 +0000
Message-ID: <516645.patch.043ea422382f@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/043ea422382f65efc0e8d4e7460bb3461a6e3d91
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/yggdrasil.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
index 5b0762c7f08f..9086d1108fe2 100644
--- a/nixos/tests/yggdrasil.nix
+++ b/nixos/tests/yggdrasil.nix
@@ -138,6 +138,7 @@ in
             services.httpd.enable = true;
             services.httpd.adminAddr = "foo@example.org";
             networking.firewall.allowedTCPPorts = [ 80 ];
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
