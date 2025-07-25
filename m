From: "Marc Plano-Lesay" <kernald@enoent.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: accept originUrls following rfc8252
Date: Fri, 25 Jul 2025 01:51:43 +0000
Message-ID: <428204.patch.a16d7ce4ea5b@nixpkgs.nixlore.dev>
In-Reply-To: <428204@nixpkgs.nixlore.dev>
References: <428204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428204/commits/a16d7ce4ea5be5bba52ff0ef6b13b37d9028bc83
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://datatracker.ietf.org/doc/html/rfc8252#section-7.1,
private use URIs should only have a single slash after the scheme
component as there's no naming authority.
---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 02774fe114da..77aa6bafebab 100644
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
