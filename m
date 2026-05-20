From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.licenses: only define OR and AND once
Date: Wed, 20 May 2026 04:09:50 +0000
Message-ID: <522139.patch.22fcb80812e3@nixpkgs.nixlore.dev>
In-Reply-To: <522139@nixpkgs.nixlore.dev>
References: <522139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522139/commits/22fcb80812e352419b26e1063f3bf27fd61098a0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/helpers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index b234515284f8..ea02d2d2a3bb 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -21,11 +21,12 @@ rec {
     - [license] license expression to check
   */
   evaluateProperty =
-    predicate: permissive: license:
+    predicate: permissive:
     let
       OR = if permissive then lib.any else lib.all;
       AND = if permissive then lib.all else lib.any;
     in
+    license:
     if license.licenseType == "simple" then
       predicate license
     else if license.licenseType == "compound" then
