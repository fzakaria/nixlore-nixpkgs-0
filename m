From: "comonad" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coq: disable parallel build for version < 8.14
Date: Mon, 29 Dec 2025 05:35:00 +0000
Message-ID: <474970.patch.c7ad16d99a56@nixpkgs.nixlore.dev>
In-Reply-To: <474970@nixpkgs.nixlore.dev>
References: <474970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474970/commits/c7ad16d99a568fdf4df9688ba08da67963c71300
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix irreproducible build issues at https://github.com/NixOS/nixpkgs/pull/474970
---
 pkgs/applications/science/logic/coq/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index e3f5f7619fd6..590c2d6a2d12 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -264,7 +264,8 @@ let
     ]
     ++ lib.optional buildIde "coqide"
     ++ lib.optional (!coqAtLeast "8.14") "bin/votour";
-    enableParallelBuilding = true;
+    # workaround for irreproducible build error in https://github.com/NixOS/nixpkgs/pull/474970
+    enableParallelBuilding = coqAtLeast "8.14";
 
     createFindlibDestdir = true;
 
