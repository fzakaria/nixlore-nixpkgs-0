From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] lib.fetchers: reuse default hash names between calls
Date: Wed, 20 May 2026 02:11:29 +0000
Message-ID: <522121.patch.cb3f3435bbc4@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/cb3f3435bbc4ee6a2068487f9911571b5b85a8ba
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 2ce5483e86e2..d4ae5f7dd996 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -1,10 +1,14 @@
 # snippets that can be shared by multiple fetchers (pkgs/build-support)
 { lib }:
 let
-  commonH = hashTypes: rec {
-    hashNames = [ "hash" ] ++ hashTypes;
-    hashSet = genAttrs hashNames (const { });
-  };
+  commonH =
+    let
+      defaultHashNames = [ "hash" ];
+    in
+    hashTypes: rec {
+      hashNames = defaultHashNames ++ hashTypes;
+      hashSet = genAttrs hashNames (const { });
+    };
 
   fakeH = {
     hash = lib.fakeHash;
