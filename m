From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: mark as broken on Darwin
Date: Sun, 20 Sep 2026 21:16:34 +0000
Message-ID: <565347.patch.9b1cbd56a7c9@nixpkgs.nixlore.dev>
In-Reply-To: <565347@nixpkgs.nixlore.dev>
References: <565347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565347/commits/9b1cbd56a7c987fa7b3000b638b2d58bf65bb3eb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 505933076cad..f40b43d8f386 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -166,5 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.maintainers.patrickdag
       lib.maintainers.yash-garg
     ];
+    # Broken on Darwin due to lack of a Darwin maintainer, see https://github.com/NixOS/nixpkgs/issues/565283
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
