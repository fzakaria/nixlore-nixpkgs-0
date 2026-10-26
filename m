From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grpc: enable strictDeps
Date: Mon, 26 Oct 2026 13:41:01 +0000
Message-ID: <579220.patch.b90c6b865aa8@nixpkgs.nixlore.dev>
In-Reply-To: <579220@nixpkgs.nixlore.dev>
References: <579220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579220/commits/b90c6b865aa84d4e9919e96f905188aa416ae587
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 44efb2a1ecf7..248b77f85c87 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libnsl ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DgRPC_ZLIB_PROVIDER=package"
     "-DgRPC_CARES_PROVIDER=package"
