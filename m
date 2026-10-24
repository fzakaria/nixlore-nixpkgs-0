From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] lib/strings/trimWith: partially apply primops
Date: Sat, 24 Oct 2026 03:23:31 +0000
Message-ID: <578148.patch.d0f78889c681@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/d0f78889c681cd50163387b83960299364353589
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index f43284360099..8da2ea0bd0ff 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -539,7 +539,7 @@ rec {
 
       # To match up until trailing whitespace, we need to capture a
       # group that ends with a non-whitespace character.
-      regex =
+      matchRegex = match (
         if start && end then
           "[${chars}]*(.*[^${chars}])[${chars}]*"
         else if start then
@@ -547,13 +547,14 @@ rec {
         else if end then
           "(.*[^${chars}])[${chars}]*"
         else
-          "(.*)";
+          "(.*)"
+      );
     in
     s:
     let
       # If the string was empty or entirely whitespace,
       # then the regex may not match and `res` will be `null`.
-      res = match regex s;
+      res = matchRegex s;
     in
     optionalString (res != null) (head res);
 
