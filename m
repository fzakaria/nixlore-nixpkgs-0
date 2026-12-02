From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] lib/modules/pushDownProperties: inline mkIf
Date: Wed, 02 Dec 2026 06:59:02 +0000
Message-ID: <596454.patch.5cd68c2f1715@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/5cd68c2f1715936330343d4f0029b820aab495c4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the most called functions according to NIX_COUNT_CALLS.
---
 lib/modules.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6a4619b6d9fe..b2433c64ae7e 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1527,7 +1527,12 @@ let
     in
     cfg:
     if cfg._type == "if" then
-      pushDownContent (_: mkIf cfg.condition) cfg.content
+      # Inlined `mkIf cfg.condition`, since this is a very hot function
+      pushDownContent (_: content: {
+        _type = "if";
+        condition = cfg.condition;
+        inherit content;
+      }) cfg.content
     else if cfg._type == "merge" then
       concatMap (cfg: if cfg ? _type then pushDownProperties cfg else [ cfg ]) cfg.contents
     else if cfg._type == "override" then
