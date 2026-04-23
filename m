From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakasi: fix Darwin build by setting `-std=gnu17`
Date: Thu, 23 Apr 2026 22:36:38 +0000
Message-ID: <512934.patch.06a67ef96d94@nixpkgs.nixlore.dev>
In-Reply-To: <512934@nixpkgs.nixlore.dev>
References: <512934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512934/commits/06a67ef96d94d09c0fdadf213869b02c95ba0f97
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakasi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
index 9d6d8d0b3244..4ac9b7b6e8c6 100644
--- a/pkgs/by-name/ka/kakasi/package.nix
+++ b/pkgs/by-name/ka/kakasi/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   env = lib.optionalAttrs (!stdenv.cc.isClang) {
     NIX_CFLAGS_COMPILE = "-std=gnu17";
   };
