From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib/types.record: support per-field `apply`
Date: Sun, 12 Apr 2026 07:41:54 +0000
Message-ID: <509197.patch.68669a2de742@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/68669a2de742f6e9127d759bc43a0f9e2ff49bcb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some heavily-used submodules (e.g. `users.users.<name>`) rely on
`mkOption.apply` for cheap input validation. Exposing the same hook on
record fields lets those modules move to `types.record` without losing
semantics or having to push the check into a more expensive custom
type.
---
 lib/types.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index c6fe17bf8d3a..b8e81441621a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1202,7 +1202,9 @@ rec {
             n: field: mergeDefinitions (loc ++ [ n ]) field.type (fieldDefs n field)
           ) fields;
 
-          final = mapAttrs (_: m: m.mergedValue) fieldMerges;
+          final = mapAttrs (
+            n: m: if fields.${n} ? apply then fields.${n}.apply m.mergedValue else m.mergedValue
+          ) fieldMerges;
         in
         if unknown != { } then
           throw ''
