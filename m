From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: 0.24.5 -> 0.26.0
Date: Thu, 23 Jul 2026 22:06:50 +0000
Message-ID: <544340.r4768566594@nixpkgs.nixlore.dev>
In-Reply-To: <544340@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340#pullrequestreview-4768566594
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like we only need to move the topmost key, all the other changes are to options that aren't specified in the module
```diff
diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 3b99fe8a6adf..6c93fb492075 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -145,7 +145,7 @@ in
               };
             };
 
-            global = {
+            transfers = {
               # TODO speed units
               upload = {
                 slots = mkOption {
```
