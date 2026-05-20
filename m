From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] lib.fetchers.normalizeHash: avoid expensive builtins.tail call
Date: Wed, 20 May 2026 02:11:28 +0000
Message-ID: <522121.patch.a64ab557a09c@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/a64ab557a09c60d260fe2330e97b136529ccdecb
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index a2abddf89de4..2ce5483e86e2 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -15,7 +15,7 @@ let
   inherit (lib)
     concatMapStringsSep
     head
-    tail
+    length
     throwIf
     ;
   inherit (lib.attrsets)
@@ -125,7 +125,7 @@ rec {
           in
           if hashesAsNVPairs == [ ] then
             throwIf required "fetcher called without `hash`" null
-          else if tail hashesAsNVPairs != [ ] then
+          else if length hashesAsNVPairs != 1 then
             throw "fetcher called with mutually-incompatible arguments: ${
               concatMapStringsSep ", " (a: a.name) hashesAsNVPairs
             }"
