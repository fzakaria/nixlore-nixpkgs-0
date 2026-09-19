From: "Jameel Al-Aziz" <jameel@bastion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sesh: drop go-mockery buildGoModule override
Date: Sat, 19 Sep 2026 20:26:26 +0000
Message-ID: <565040.patch.98afd5ad3ec5@nixpkgs.nixlore.dev>
In-Reply-To: <565040@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040/commits/98afd5ad3ec5827e44a15a2593314112c07675bd
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go-mockery now takes buildGo127Module, so the previous override is an
unexpected argument and breaks evaluation.

Assisted-by: Cursor (Grok 4.6)
---
 pkgs/by-name/se/sesh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index df7b9ba24370..165f856b2b16 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -12,7 +12,7 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   nativeBuildInputs = [
-    (go-mockery.override { buildGoModule = buildGo127Module; })
+    go-mockery
     writableTmpDirAsHomeHook
   ];
 
