From: "Amanda Graven" <amanda@graven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: Add example to onionServices.name.map
Date: Sun, 15 Mar 2026 16:35:39 +0000
Message-ID: <500118.patch.7d0213ac696e@nixpkgs.nixlore.dev>
In-Reply-To: <500118@nixpkgs.nixlore.dev>
References: <500118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500118/commits/7d0213ac696ebf1afc00753396be693d24aae624
X-GitHub-Login: agraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 359745b4060d..14a79e2ff7ad 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -771,6 +771,15 @@ in
                         }
                       ))
                     ]);
+                  example = [
+                    {
+                      port = 9000;
+                      target = {
+                        addr = "127.0.0.1";
+                        port = 9123;
+                      };
+                    }
+                  ];
                   apply = map (
                     v:
                     if lib.isInt v then
