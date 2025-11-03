From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: fix pname and version overriding
Date: Mon, 03 Nov 2025 18:29:30 +0000
Message-ID: <458183.patch.7e212bfdd58e@nixpkgs.nixlore.dev>
In-Reply-To: <458183@nixpkgs.nixlore.dev>
References: <458183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458183/commits/7e212bfdd58e19200c88da85a6e57448b050cb73
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 88e7bfaa7809..53b03e91dc1e 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -230,7 +230,7 @@ lib.extendMkDerivation {
 
     {
       name =
-        if pname != null && version != null then
+        if finalAttrs.pname or null != null && finalAttrs.version or null != null then
           "${finalAttrs.pname}-${finalAttrs.version}"
         else if showURLs then
           "urls"
