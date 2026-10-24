From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lib/strings/isStorePath: partially apply primops
Date: Sat, 24 Oct 2026 03:23:34 +0000
Message-ID: <578148.patch.823f6edc6c98@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/823f6edc6c98b8b1b4c358f15e52c371c9b1e7c8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index b340a92da96a..88190f89645d 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2734,12 +2734,15 @@ rec {
     :::
   */
   isStorePath =
+    let
+      getFirstChar = substring 0 1;
+    in
     x:
     if isStringLike x then
       let
         str = toString x;
       in
-      substring 0 1 str == "/"
+      getFirstChar str == "/"
       && (
         dirOf str == storeDir
         # Match content‐addressed derivations, which _currently_ do not have a
