From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: fix build
Date: Wed, 25 Nov 2026 01:03:46 +0000
Message-ID: <592763.patch.92b03f1f2bd6@nixpkgs.nixlore.dev>
In-Reply-To: <592763@nixpkgs.nixlore.dev>
References: <592763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592763/commits/92b03f1f2bd69ea794a14b39268b1ed865da4275
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 46bd8a367379..cf0af2c4aeed 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -75,6 +75,7 @@ buildGoModule (finalAttrs: {
   // lib.optionalAttrs (withNaiveOutbound && withStaticCronet) {
     CGO_ENABLED = 1;
     CGO_LDFLAGS = "-fuse-ld=lld";
+    CGO_LDFLAGS_ALLOW = "-l:libcronet\\.a";
   };
 
   nativeBuildInputs = [
