From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/passless: make CLI available to users
Date: Fri, 21 Aug 2026 12:47:03 +0000
Message-ID: <555050.patch.0f6adb55e5ee@nixpkgs.nixlore.dev>
In-Reply-To: <555050@nixpkgs.nixlore.dev>
References: <555050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555050/commits/0f6adb55e5ee388b89d448432d3cd7fb77d7a17e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/passless.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/passless.nix b/nixos/modules/programs/passless.nix
index b25b2bd3d15d..4d33a460127b 100644
--- a/nixos/modules/programs/passless.nix
+++ b/nixos/modules/programs/passless.nix
@@ -127,6 +127,11 @@ in
 
       };
     };
+
+    # So users can use the `passless client` command
+    users.users = lib.genAttrs cfg.users (_: {
+      packages = [ cfg.package ];
+    });
   };
 
   meta.maintainers = with lib.maintainers; [ erictapen ];
