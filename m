From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ci/nixpkgs-vet: ignore .github/ and ci/ folders
Date: Wed, 20 Aug 2025 15:03:44 +0000
Message-ID: <435294.patch.4d996cfb2f82@nixpkgs.nixlore.dev>
In-Reply-To: <435294@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294/commits/4d996cfb2f823395c5fb469d9dee918f6a710cc3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet doesn't care about our CI infrastructure, so ignoring these
files will lead to more cache hits when iterating on CI related PRs.
---
 ci/nixpkgs-vet.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
index d3103579730d..7c11dffc4f9b 100644
--- a/ci/nixpkgs-vet.nix
+++ b/ci/nixpkgs-vet.nix
@@ -13,7 +13,10 @@ let
     with lib.fileset;
     path:
     toSource {
-      fileset = (gitTracked path);
+      fileset = difference (gitTracked path) (unions [
+        (path + /.github)
+        (path + /ci)
+      ]);
       root = path;
     };
 
