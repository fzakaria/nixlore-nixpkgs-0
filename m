From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/warpgate: add `log.audit_retention`
Date: Tue, 21 Apr 2026 04:38:01 +0000
Message-ID: <511976.patch.7688f7f735ca@nixpkgs.nixlore.dev>
In-Reply-To: <511976@nixpkgs.nixlore.dev>
References: <511976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511976/commits/7688f7f735ca862264bcb4d8327170e67fb89782
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and clarify what `log.retention` does
---
 nixos/modules/services/security/warpgate.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index 2cb9d44e92a0..4ca994e70f31 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -349,8 +349,13 @@ in
                   "json"
                 ];
               };
+              audit_retention = mkOption {
+                description = "How long Warpgate keeps its audit logs.";
+                default = "1year";
+                type = str;
+              };
               retention = mkOption {
-                description = "How long Warpgate keep its logs.";
+                description = "How long Warpgate keeps its non-audit logs and session recordings.";
                 default = "7days";
                 type = str;
               };
