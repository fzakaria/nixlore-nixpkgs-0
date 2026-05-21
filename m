From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.generators.toGitINI: avoid creating several variables on every call
Date: Thu, 21 May 2026 22:33:25 +0000
Message-ID: <522818.patch.af62ce48876c@nixpkgs.nixlore.dev>
In-Reply-To: <522818@nixpkgs.nixlore.dev>
References: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818/commits/af62ce48876c09dfb7b32ca0f794ef3bb53d3ddf
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 0b8393e8ebe2..9361404a5a0e 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -381,15 +381,17 @@ rec {
   toGitINI =
     let
       mkSectionName =
+        let
+          containsQuote = hasInfix ''"'';
+        in
         name:
         let
-          containsQuote = hasInfix ''"'' name;
           sections = splitString "." name;
-          section = head sections;
-          subsections = tail sections;
-          subsection = concatStringsSep "." subsections;
         in
-        if containsQuote || subsections == [ ] then name else ''${section} "${subsection}"'';
+        if containsQuote name || length sections == 1 then
+          name
+        else
+          ''${head sections} "${concatStringsSep "." (tail sections)}"'';
 
       mkValueString =
         v:
