From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] lib/strings/addContextFrom: partially apply primops
Date: Sat, 24 Oct 2026 03:23:32 +0000
Message-ID: <578148.patch.18bdecb975a5@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/18bdecb975a585ac2c7ac83f9ed4879e35ee13ce
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 8da2ea0bd0ff..05a3cac3fdb7 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1752,7 +1752,11 @@ rec {
 
     :::
   */
-  addContextFrom = src: target: substring 0 0 src + target;
+  addContextFrom =
+    let
+      substring' = substring 0 0;
+    in
+    src: target: substring' src + target;
 
   /**
     Cut a string with a separator and produces a list of strings which
