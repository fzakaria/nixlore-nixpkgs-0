From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fetchurl/boot: use `head foo` instead of `elemAt foo 0`
Date: Fri, 22 May 2026 04:39:24 +0000
Message-ID: <522909.patch.14848d5db592@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/14848d5db592ca784d28003e9f8abfcd5f8db465
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index e6c72eccdb31..a04716430153 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -53,5 +53,5 @@ import <nix/fetchurl.nix> {
       url_ = handleUrl url;
       m = match "mirror://([a-z]+)/(.*)" url_;
     in
-    if m == null then url_ else head (mirrors.${elemAt m 0}) + (elemAt m 1);
+    if m == null then url_ else head (mirrors.${head m}) + (elemAt m 1);
 }
