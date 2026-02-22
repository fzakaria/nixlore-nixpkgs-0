From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bentopdf: fix broken string escape
Date: Sun, 22 Feb 2026 05:24:28 +0000
Message-ID: <492943.patch.ed908ddffb8b@nixpkgs.nixlore.dev>
In-Reply-To: <492943@nixpkgs.nixlore.dev>
References: <492943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492943/commits/ed908ddffb8b2f0478bb36391635be5253cc5290
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix, `"\."` is the same as `"."`, which is almost certainly not what
was intended when writing this regular expression. `"\\."` ensures that
this evaluates to `\.`, which is a literal `.` in regex.

This was found using Lix on main, which is deprecating these invalid
escapes:
https://git.lix.systems/lix-project/lix/src/commit/01ff67595bb138b8d1db866d2c5cedd17627f16c/doc/manual/rl-next/deprecated-features.md.
---
 nixos/modules/services/web-apps/bentopdf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
index 651896c41ea4..bf03beccc938 100644
--- a/nixos/modules/services/web-apps/bentopdf.nix
+++ b/nixos/modules/services/web-apps/bentopdf.nix
@@ -71,7 +71,7 @@ in
             '';
           };
 
-          locations."~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$".extraConfig = ''
+          locations."~* \\.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$".extraConfig = ''
             expires 1y;
             add_header Cache-Control "public, immutable";
           '';
