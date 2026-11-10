From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] lib/modules/mergeModules': inline variable
Date: Tue, 10 Nov 2026 17:56:28 +0000
Message-ID: <586292.patch.b31c1a115c19@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/b31c1a115c19d797641c598bed2cb57ce36a5a34
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 340b7d620926..aa24198738a2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1038,11 +1038,9 @@ let
               };
             };
           };
-
-      matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
     in
     {
-      inherit matchedOptions;
+      matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
 
       unmatchedDefns =
         if configs == [ ] then
