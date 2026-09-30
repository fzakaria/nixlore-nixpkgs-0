From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.fixed-points.toExtension: inherit binding
Date: Wed, 30 Sep 2026 02:33:37 +0000
Message-ID: <568472.patch.3647d89269bc@nixpkgs.nixlore.dev>
In-Reply-To: <568472@nixpkgs.nixlore.dev>
References: <568472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568472/commits/3647d89269bc0b0d9cc0e56da3bf33d69c4ca91a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 699b2bc39513..450b142e7d1d 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -509,13 +509,16 @@ rec {
     :::
   */
   toExtension =
+    let
+      inherit (lib) isFunction;
+    in
     f:
-    if lib.isFunction f then
+    if isFunction f then
       final: prev:
       let
         fPrev = f prev;
       in
-      if lib.isFunction fPrev then
+      if isFunction fPrev then
         # f is (final: prev: { ... })
         f final prev
       else
