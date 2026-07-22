From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] splice: splice callable sets
Date: Wed, 22 Jul 2026 12:27:04 +0000
Message-ID: <544532.patch.b3a789b549fb@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/b3a789b549fbc36dd7341c708853794867df7efc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..49f786a2670a 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -61,6 +61,8 @@ let
         # on to splice them together.
         if lib.isDerivation defaultValue then
           augmentedValue // lib.genAttrs outputNames (out: outputSplice.${out})
+        else if defaultValue ? __functor then
+          augmentedValue // spliceReal value'
         else if lib.isAttrs defaultValue then
           spliceReal value'
         else
