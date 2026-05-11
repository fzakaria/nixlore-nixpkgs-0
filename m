From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] lib.strings.toSentenceCase: use -1 trick instead of computing stringLength
Date: Mon, 11 May 2026 17:27:43 +0000
Message-ID: <519085.patch.4a438d1a8ae7@nixpkgs.nixlore.dev>
In-Reply-To: <519085@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085/commits/4a438d1a8ae75fdc07da2aa22cde2491af299f82
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index f9b653ff1670..53dc515ac3f8 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1594,7 +1594,7 @@ rec {
       (
         let
           firstChar = substring 0 1 str;
-          rest = substring 1 (stringLength str) str;
+          rest = substring 1 (-1) str; # -1 takes till the end of the string
         in
         addContextFrom str (toUpper firstChar + toLower rest)
       );
