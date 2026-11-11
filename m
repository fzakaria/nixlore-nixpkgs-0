From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: fix license
Date: Wed, 11 Nov 2026 21:47:00 +0000
Message-ID: <586921.patch.335fb7537941@nixpkgs.nixlore.dev>
In-Reply-To: <586921@nixpkgs.nixlore.dev>
References: <586921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586921/commits/335fb7537941958be6320bf42295a8d034c6ff74
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/Nukesor/pueue/blob/v4.0.4/Cargo.toml#L10
---
 pkgs/by-name/pu/pueue/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pueue/package.nix b/pkgs/by-name/pu/pueue/package.nix
index 7a0975e5e862..b6b4a7fb0e93 100644
--- a/pkgs/by-name/pu/pueue/package.nix
+++ b/pkgs/by-name/pu/pueue/package.nix
@@ -59,7 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       processed, even if you no longer have any active ssh sessions.
     '';
     changelog = "https://github.com/Nukesor/pueue/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [ sarcasticadmin ];
   };
 })
