From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/default: remove insecure Nix 2.3 config
Date: Tue, 12 Aug 2025 10:02:26 +0000
Message-ID: <433053.patch.f05c8ddfd76e@nixpkgs.nixlore.dev>
In-Reply-To: <433053@nixpkgs.nixlore.dev>
References: <433053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433053/commits/f05c8ddfd76ef7f749e5e2d33c0a683374c6f423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3 has been removed on unstable and is not used by CI anymore, thus
we don't need the custom config for it anymore.

(cherry picked from commit fa0cba1c398faad0b810555daea3bfeb05719a8c)
---
 ci/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 46c3c77064b9..c75de0ff2b9a 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -17,13 +17,7 @@ let
     else
       nixpkgs;
 
-  pkgs = import nixpkgs' {
-    inherit system;
-    config = {
-      permittedInsecurePackages = [ "nix-2.3.18" ];
-    };
-    overlays = [ ];
-  };
+  pkgs = import nixpkgs' { inherit system; };
 
   fmt =
     let
