From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmc: fix compilation error on darwin
Date: Tue, 09 Dec 2025 02:23:13 +0000
Message-ID: <469151.patch.49e6e97f9f46@nixpkgs.nixlore.dev>
In-Reply-To: <469151@nixpkgs.nixlore.dev>
References: <469151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469151/commits/49e6e97f9f4681c8e875541fecee2acbcb0bedc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed #468915.

(cherry picked from commit 825ed2a5f270eaeb2facbcea9968f5d89023ba4e)
---
 pkgs/by-name/cb/cbmc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index bee94b36009f..91e5bcf21edb 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-Wno-error=unused-but-set-variable"
       # fix "passing no argument for the '...' parameter of a variadic macro is a C++20 extension"
       "-Wno-error=c++20-extensions"
+      # fix "first argument in call to 'memset' is a pointer to non-trivially copyable type"
+      "-Wno-error=nontrivial-memcall"
     ]
   );
 
