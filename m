From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vboot-utils: enable nss support
Date: Mon, 19 Oct 2026 22:55:40 +0000
Message-ID: <576156.patch.2c7117130e37@nixpkgs.nixlore.dev>
In-Reply-To: <576156@nixpkgs.nixlore.dev>
References: <576156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576156/commits/2c7117130e37b89a93bafea518ef6a9129978a60
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot-utils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
index 3fe7068e673b..72fd67f7e4f1 100644
--- a/pkgs/by-name/vb/vboot-utils/package.nix
+++ b/pkgs/by-name/vb/vboot-utils/package.nix
@@ -9,8 +9,10 @@
   libyaml,
   xz,
   flashrom,
+  nss,
 
   withFlashrom ? true,
+  withNss ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     xz
   ]
+  ++ lib.optional withNss nss
   ++ lib.optional withFlashrom finalAttrs.passthru.flashromChromeos;
 
   enableParallelBuilding = true;
