From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: declare .settings.experimental-features
Date: Sat, 22 Aug 2026 18:27:02 +0000
Message-ID: <555468.patch.50383adbd00d@nixpkgs.nixlore.dev>
In-Reply-To: <555468@nixpkgs.nixlore.dev>
References: <555468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555468/commits/50383adbd00d78b20e7cae3a44042e1b67796a68
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for documentation and for ensured mergeability
---
 nixos/modules/config/nix.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 671d0f7865e1..db9e70bb9c3f 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -252,6 +252,16 @@ in
               '';
             };
 
+            experimental-features = mkOption {
+              type = with types; listOf str;
+              default = [ ];
+              example = [ "ca-derivations" ];
+              description = ''
+                List of experimental features to enable in Nix.
+                See <https://nixos.org/manual/nix/stable/development/experimental-features> for available features.
+              '';
+            };
+
             sandbox = mkOption {
               type = types.either types.bool (types.enum [ "relaxed" ]);
               default = true;
