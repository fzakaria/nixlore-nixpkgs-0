From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python3Packages.torchlensmaker.tests: run python with -P
Date: Tue, 17 Nov 2026 18:55:58 +0000
Message-ID: <589612.patch.fa7756cac6c2@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/fa7756cac6c2c341b0b388b91a63df4ddadfc924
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
 .../development/python-modules/torchlensmaker/tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchlensmaker/tests/default.nix b/pkgs/development/python-modules/torchlensmaker/tests/default.nix
index b83f2ed67ea9..34561ce9147e 100644
--- a/pkgs/development/python-modules/torchlensmaker/tests/default.nix
+++ b/pkgs/development/python-modules/torchlensmaker/tests/default.nix
@@ -10,6 +10,6 @@ runCommand "test-torchlensmaker"
     ];
   }
   ''
-    python ${./landscape.py}
+    python -P ${./landscape.py}
     mv landscape.json $out
   ''
