From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fetchurl: make showURLs overridable via <pkg>.overrideAttrs
Date: Mon, 24 Nov 2025 06:02:35 +0000
Message-ID: <464474.patch.ec38a43e020b@nixpkgs.nixlore.dev>
In-Reply-To: <464474@nixpkgs.nixlore.dev>
References: <464474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464474/commits/ec38a43e020b3e1052831c8f362c1ef24d66a354
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index fe3ec3247713..082776e9b58f 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -241,7 +241,7 @@ lib.extendMkDerivation {
       name =
         if finalAttrs.pname or null != null && finalAttrs.version or null != null then
           "${finalAttrs.pname}-${finalAttrs.version}"
-        else if showURLs then
+        else if finalAttrs.showURLs then
           "urls"
         else if name != null then
           name
