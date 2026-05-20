From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.licenses: use && for exception licenses
Date: Wed, 20 May 2026 04:09:53 +0000
Message-ID: <522139.patch.188332951516@nixpkgs.nixlore.dev>
In-Reply-To: <522139@nixpkgs.nixlore.dev>
References: <522139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522139/commits/1883329515168a1c9db852f046a62cf867f534dc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems preferable to iterating over a two-element list.
licenseType.exception is only used by lib.licenses.WITH, which I don't
see any usage of in tree - but thought I might as well.
---
 lib/licenses/helpers.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index c64926284454..b4af85b90113 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -11,10 +11,7 @@ let
       else
         throw "Unknown license operator"
     else if license.licenseType == "exception" then
-      AND evaluateSubProperty [
-        license.license
-        license.exception
-      ]
+      evaluateSubProperty license.license && evaluateSubProperty license.exception
     else if license.licenseType == "plus" then
       evaluateSubProperty license.license
     else
