From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfal2: fix enablePluginStatus.dcap (don't rely on dcap.meta.broken)
Date: Wed, 07 Oct 2026 11:29:57 +0000
Message-ID: <571280.patch.895139f1127d@nixpkgs.nixlore.dev>
In-Reply-To: <571280@nixpkgs.nixlore.dev>
References: <571280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571280/commits/895139f1127dd35a9b3cebefb95c1007622c21f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.broken will be flipped true
under certain Nixpkgs configuration (allowBroken),
so specify the condition directly.

(cherry picked from commit c7d198be58e58df706cd46d5509445054003ddd6)
---
 pkgs/by-name/gf/gfal2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
index 9d18aa943cea..7a1c0ce65b5c 100644
--- a/pkgs/by-name/gf/gfal2/package.nix
+++ b/pkgs/by-name/gf/gfal2/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.enablePluginStatus = {
     # TODO: Change back to `true` once dcap is fixed on Darwin.
-    dcap = !dcap.meta.broken;
+    dcap = !stdenv.hostPlatform.isDarwin;
     file = true;
     gridftp = false;
     # davix-copy's dependency gsoap is currently only available on Linux.
