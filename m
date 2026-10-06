From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfal2: fix enablePluginStatus.dcap (don't rely on dcap.meta.broken)
Date: Tue, 06 Oct 2026 14:03:51 +0000
Message-ID: <570894.patch.c7d198be58e5@nixpkgs.nixlore.dev>
In-Reply-To: <570894@nixpkgs.nixlore.dev>
References: <570894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570894/commits/c7d198be58e58df706cd46d5509445054003ddd6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.broken will be flipped true
under certain Nixpkgs configuration (allowBroken),
so specify the condition directly.
---
 pkgs/by-name/gf/gfal2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
index e621f2c396e4..0d4489922926 100644
--- a/pkgs/by-name/gf/gfal2/package.nix
+++ b/pkgs/by-name/gf/gfal2/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.enablePluginStatus = {
     # TODO: Change back to `true` once dcap is fixed on Darwin.
-    dcap = !dcap.meta.broken;
+    dcap = !stdenv.hostPlatform.isDarwin;
     file = true;
     gridftp = false;
     # davix-copy's dependency gsoap is currently only available on Linux.
