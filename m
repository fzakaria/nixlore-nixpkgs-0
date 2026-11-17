From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] julia.tests.top-julia-packages: run python with -P
Date: Tue, 17 Nov 2026 18:55:54 +0000
Message-ID: <589612.patch.9a0f7c4ad088@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/9a0f7c4ad08851b2a58bccf23b5f3e0673286006
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/julia-modules/tests/top-julia-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/tests/top-julia-packages.nix b/pkgs/development/julia-modules/tests/top-julia-packages.nix
index 3a3a9f13a2f4..32e0a2806dba 100644
--- a/pkgs/development/julia-modules/tests/top-julia-packages.nix
+++ b/pkgs/development/julia-modules/tests/top-julia-packages.nix
@@ -36,5 +36,5 @@ runCommand "top-julia-packages.yaml"
     ];
   }
   ''
-    python ${./process_top_n.py} ${package-requests} ${registry} > $out
+    python -P ${./process_top_n.py} ${package-requests} ${registry} > $out
   ''
