From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] lib/modules/pushDownProperties: partially apply function calls
Date: Wed, 04 Nov 2026 06:37:53 +0000
Message-ID: <583020.patch.d9a395ea018a@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/d9a395ea018a2a9336cac7195f4c85ea46b4f4a7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1270ecba894b..40f5552c3b60 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1412,11 +1412,11 @@ let
     cfg:
     if cfg ? _type then
       if cfg._type == "if" then
-        map (mapAttrsIfAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
+        map (mapAttrsIfAttrs (n: mkIf cfg.condition)) (pushDownProperties cfg.content)
       else if cfg._type == "merge" then
         concatMap pushDownProperties cfg.contents
       else if cfg._type == "override" then
-        map (mapAttrsIfAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
+        map (mapAttrsIfAttrs (n: mkOverride cfg.priority)) (pushDownProperties cfg.content)
       # FIXME: handle mkOrder?
       else
         [ cfg ]
