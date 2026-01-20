From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: add deprecation warning for 'lib.types.types'
Date: Tue, 20 Jan 2026 20:17:44 +0000
Message-ID: <482063.patch.1d45959f586c@nixpkgs.nixlore.dev>
In-Reply-To: <482063@nixpkgs.nixlore.dev>
References: <482063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482063/commits/1d45959f586c4d6b08ef54b4bc186f4133ef09ac
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index bd9ac93df472..f417a0d03000 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1696,7 +1696,5 @@ rec {
     in
     if merged == null then setType "merge-error" { error = "Cannot merge types"; } else merged;
 
-  # TODO: Migrate usage of lib.types.types in nixpkgs
-  # Then add a deprecation warning
-  types = lib.types;
+  types = lib.warn "lib.types.types is deprecated, please use lib.types instead." lib.types;
 }
