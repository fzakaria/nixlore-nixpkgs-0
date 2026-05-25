From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cling: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 14:39:19 +0000
Message-ID: <524042.patch.ca54e4ed154c@nixpkgs.nixlore.dev>
In-Reply-To: <524042@nixpkgs.nixlore.dev>
References: <524042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524042/commits/ca54e4ed154c962b9e73a45d4a81e9a4550a9146
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cling/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index c22c4c87a2c2..835cb07d5993 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -99,7 +99,7 @@ let
       "-DLLVM_ENABLE_LIBCXXABI=ON"
     ];
 
-    CPPFLAGS = if useLLVMLibcxx then [ "-stdlib=libc++" ] else [ ];
+    env.CPPFLAGS = lib.optionalString useLLVMLibcxx "-stdlib=libc++";
 
     postInstall = ''
       mkdir -p $out/share/Jupyter
