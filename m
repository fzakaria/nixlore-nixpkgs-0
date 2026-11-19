From: "Gerardo Doro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] opengym: fix nginx.hostName default for doc builds
Date: Thu, 19 Nov 2026 23:37:58 +0000
Message-ID: <590663.patch.ab7e2f14cb05@nixpkgs.nixlore.dev>
In-Reply-To: <590663@nixpkgs.nixlore.dev>
References: <590663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590663/commits/ab7e2f14cb054de0902f7ac3c11d4fc0f9acb06a
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use static default with literalExpression for defaultText to avoid
referencing cfg during documentation builds.

Co-Authored-By: OpenCode (Nemotron 3 Ultra) <noreply@opencode.ai>
---
 nixos/modules/services/web-apps/opengym.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/opengym.nix b/nixos/modules/services/web-apps/opengym.nix
index de9e2a2b0252..e37588e8af37 100644
--- a/nixos/modules/services/web-apps/opengym.nix
+++ b/nixos/modules/services/web-apps/opengym.nix
@@ -250,7 +250,8 @@ in
 
       hostName = lib.mkOption {
         type = lib.types.str;
-        default = cfg.rpId;
+        default = "localhost";
+        defaultText = lib.literalExpression "config.services.opengym.rpId";
         description = "Server name the nginx virtualHost listens on (defaults to rpId).";
       };
 
