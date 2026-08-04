From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.types.submoduleWith: check isAttrs after constant bool
Date: Tue, 04 Aug 2026 18:58:21 +0000
Message-ID: <549252.patch.0fe26fc46fca@nixpkgs.nixlore.dev>
In-Reply-To: <549252@nixpkgs.nixlore.dev>
References: <549252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549252/commits/0fe26fc46fca9ca07b790453246858747812e502
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index a962a65aa87c..abf7cb42428f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1430,7 +1430,7 @@ rec {
     let
       allModules = map (
         { value, file }:
-        if isAttrs value && shorthandOnlyDefinesConfig then
+        if shorthandOnlyDefinesConfig && isAttrs value then
           {
             _file = file;
             config = value;
