From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] lib/modules/mergeDefinitions: inline variable used once
Date: Wed, 02 Dec 2026 06:58:57 +0000
Message-ID: <596454.patch.75309de9d133@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/75309de9d13322a413b042f095df4d1e75981307
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 40b899c22e22..936f4b214327 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1410,10 +1410,8 @@ let
           }
         else
           let
-            defsNormalized = normalizeDefs defs;
-
             # Process mkOverride properties.
-            defsFiltered = filterOverrides' defsNormalized;
+            defsFiltered = filterOverrides' (normalizeDefs defs);
           in
           {
             values =
