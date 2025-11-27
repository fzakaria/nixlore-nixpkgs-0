From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oink: fix eval
Date: Thu, 27 Nov 2025 12:59:31 +0000
Message-ID: <465595.patch.44f22c674c5f@nixpkgs.nixlore.dev>
In-Reply-To: <465595@nixpkgs.nixlore.dev>
References: <465595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465595/commits/44f22c674c5f53f9163531b0d807a5d9d44a9723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8188520c4211bdcf72151451fe9a8b1adf9886b9)
---
 nixos/modules/services/networking/oink.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
index 9b3ae51f32ee..fd79eeb1f48f 100644
--- a/nixos/modules/services/networking/oink.nix
+++ b/nixos/modules/services/networking/oink.nix
@@ -12,7 +12,10 @@ let
       lib.mapAttrs' (k: v: lib.nameValuePair (lib.toLower k) v) attrs
     );
   oinkConfig = makeOinkConfig {
-    global = cfg.settings;
+    global = removeAttrs cfg.settings [
+      "apiKey"
+      "secretApiKey"
+    ];
     domains = cfg.domains;
   };
 in
