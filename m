From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib.fetchers.withNormalizedHash: move lib inherits to toplevel
Date: Wed, 20 May 2026 02:11:25 +0000
Message-ID: <522121.patch.a6ff6c6bacee@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/a6ff6c6bacee9e62e7b054785af667526aef6a51
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index f05c57a898e6..7a8174141be6 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -24,6 +24,8 @@ let
     removeAttrs
     optionalAttrs
     ;
+
+  inherit (lib.trivial) functionArgs setFunctionArgs;
 in
 rec {
 
@@ -195,9 +197,6 @@ rec {
     }:
     fetcher:
     let
-      inherit (lib.attrsets) intersectAttrs removeAttrs;
-      inherit (lib.trivial) functionArgs setFunctionArgs;
-
       inherit (commonH hashTypes) hashSet;
       fArgs = functionArgs fetcher;
 
