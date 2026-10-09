From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib/generators/mkValueStringDefault: cache variables
Date: Fri, 09 Oct 2026 20:21:46 +0000
Message-ID: <572234.patch.ece2817a69af@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/ece2817a69af9a751c129c4ab18921f8c9d39361
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index d20abb6264ab..e1302fde2b25 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -92,11 +92,11 @@ rec {
     : 2\. Function argument
   */
   mkValueStringDefault =
-    { }:
-    v:
     let
       err = t: v: abort ("generators.mkValueStringDefault: " + "${t} not supported: ${toPretty { } v}");
     in
+    { }:
+    v:
     if isInt v then
       toString v
     # convert derivations to store paths
