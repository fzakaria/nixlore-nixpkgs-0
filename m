From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shadow: don't build pam support on static
Date: Mon, 11 Aug 2025 20:32:13 +0000
Message-ID: <432924.patch.c3c99f52ca12@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924/commits/c3c99f52ca1271450240c323bca7791acf7d20e2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 43577e3280ea..74cbbbe5b574 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxcrypt
   ]
-  ++ lib.optional (pam != null && stdenv.hostPlatform.isLinux) pam
+  ++ lib.optional (pam != null && (lib.meta.availableOn stdenv.hostPlatform pam)) pam
   ++ lib.optional withLibbsd libbsd
   ++ lib.optional withTcb tcb;
 
