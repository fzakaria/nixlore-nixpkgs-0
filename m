From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/warpgate: add `settings.log.format`
Date: Fri, 15 May 2026 11:10:53 +0000
Message-ID: <520399.patch.cfbd5b34b73a@nixpkgs.nixlore.dev>
In-Reply-To: <520399@nixpkgs.nixlore.dev>
References: <520399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520399/commits/cfbd5b34b73a41037fa71ace78998138f393e17e
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 147c25bcef02bfb19af23b7604b46588599cb3e6)
---
 nixos/modules/services/security/warpgate.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index a52d0eefcb42..7d6f2ca2596c 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -283,6 +283,14 @@ in
               };
             };
             log = {
+              format = mkOption {
+                description = "The format Warpgate emits logs in.";
+                default = "text";
+                type = enum [
+                  "text"
+                  "json"
+                ];
+              };
               retention = mkOption {
                 description = "How long Warpgate keep its logs.";
                 default = "7days";
