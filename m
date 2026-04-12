From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fasthenry: fix build with gcc15
Date: Sun, 12 Apr 2026 07:12:30 +0000
Message-ID: <509191.patch.a8c76b85bda7@nixpkgs.nixlore.dev>
In-Reply-To: <509191@nixpkgs.nixlore.dev>
References: <509191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509191/commits/a8c76b85bda7b3b7fe39fbf36a6402615324e11c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fasthenry/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fasthenry/package.nix b/pkgs/by-name/fa/fasthenry/package.nix
index aaea2c87ae13..4ed15bdff8c0 100644
--- a/pkgs/by-name/fa/fasthenry/package.nix
+++ b/pkgs/by-name/fa/fasthenry/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-error=implicit-function-declaration"
     "-Wno-error=implicit-int"
     "-Wno-error=return-mismatch"
+    # gcc15
+    "-std=gnu17"
   ];
 
   makeFlags = [ "all" ]; # need "all" to be explicitely set
