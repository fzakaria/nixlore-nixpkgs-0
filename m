From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] lib/strings/removePrefix: partially apply primops
Date: Sat, 24 Oct 2026 03:23:30 +0000
Message-ID: <578148.patch.58a440517e83@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/58a440517e83ba1844e6255558998d268c0a085e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 9e1d0ddeaecd..f43284360099 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1911,7 +1911,9 @@ rec {
   removePrefix =
     prefix:
     let
-      preLen = stringLength prefix;
+      getPrefix = substring 0 (stringLength prefix);
+      # -1 will take the string until the end
+      stripPrefix = substring (stringLength prefix) (-1);
     in
     if isPath prefix then
       # Before 23.05, paths would be copied to the store before converting them
@@ -1921,12 +1923,7 @@ rec {
             There is almost certainly a bug in the calling code, since this function never removes any prefix in such a case.
             This function also copies the path to the Nix store, which may not be what you want.''
     else
-      str:
-      if substring 0 preLen str == prefix then
-        # -1 will take the string until the end
-        substring preLen (-1) str
-      else
-        str;
+      str: if getPrefix str == prefix then stripPrefix str else str;
 
   /**
     Returns a string without the specified suffix, if the suffix matches.
