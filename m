From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assetripper: fix on darwin
Date: Mon, 10 Nov 2025 04:28:12 +0000
Message-ID: <460248.patch.8a7245b3a899@nixpkgs.nixlore.dev>
In-Reply-To: <460248@nixpkgs.nixlore.dev>
References: <460248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460248/commits/8a7245b3a899de9caebaa71a72b7e89541e3b036
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assetripper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
index 4a2c3eacabfd..ca442e9496bb 100644
--- a/pkgs/by-name/as/assetripper/package.nix
+++ b/pkgs/by-name/as/assetripper/package.nix
@@ -49,7 +49,7 @@ buildDotnetModule (finalAttrs: {
   '';
 
   # Patch some prebuilt libraries fetched via NuGet.
-  fixupPhase = ''
+  fixupPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
     runHook preFixup
 
     autoPatchelf $out/lib/${finalAttrs.pname}/libnfd.so
