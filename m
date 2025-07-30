From: "Marc Plano-Lesay" <kernald@enoent.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: accept originUrls following rfc8252 (#428204)
Date: Wed, 30 Jul 2025 05:09:23 +0000
Message-ID: <429527.patch.4fd3a59d8aec@nixpkgs.nixlore.dev>
In-Reply-To: <429527@nixpkgs.nixlore.dev>
References: <429527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429527/commits/4fd3a59d8aec2367b6fb6f0b1c4b3839b87a4a80
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d25584641be0de922df034fc12c045ea6b90393)
---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index cf076e826640..970fbbfbb182 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -548,7 +548,7 @@ in
                 description = "The redirect URL of the service. These need to exactly match the OAuth2 redirect target";
                 type =
                   let
-                    originStrType = types.strMatching ".*://.*$";
+                    originStrType = types.strMatching ".*://?.*$";
                   in
                   types.either originStrType (types.nonEmptyListOf originStrType);
                 example = "https://someservice.example.com/auth/login";
