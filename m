From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlisp: fix build with GCC 15
Date: Sat, 03 Jan 2026 03:53:21 +0000
Message-ID: <476494.patch.2dbca69a1f5b@nixpkgs.nixlore.dev>
In-Reply-To: <476494@nixpkgs.nixlore.dev>
References: <476494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476494/commits/2dbca69a1f5bfd1212b6b1d1a8d83e4de482b9d1
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlisp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
index a1d4f0682593..d6cda77945ba 100644
--- a/pkgs/by-name/ne/newlisp/package.nix
+++ b/pkgs/by-name/ne/newlisp/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  # Build fails with C standard newer than C17
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   configureScript = "./configure-alt";
 
   doCheck = true;
