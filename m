From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot*: fix build with dtc 1.8
Date: Wed, 30 Sep 2026 17:43:17 +0000
Message-ID: <568745.patch.0427d857615a@nixpkgs.nixlore.dev>
In-Reply-To: <568745@nixpkgs.nixlore.dev>
References: <568745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568745/commits/0427d857615a69bb9a85582c9cf4f0408add5148
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dtc 1.8 removed the `graph_child_address` check and added the
`node_name_not_empty` error. This now rejects binman's "@<name>-SEQ"
template nodes. Upstream has yet to update binman, so we use this
workaround for now.
---
 pkgs/misc/uboot/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ae9dcb727dd4..890fbf71752c 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -83,11 +83,13 @@ let
           patchShebangs tools
           patchShebangs scripts
         ''
-        # This warning got removed in
-        # https://git.kernel.org/pub/scm/utils/dtc/dtc.git/commit/?id=cba90ce82064ad1e6d25f20d8eaa940bd2fc97ed
+        # dtc 1.8 removed the `graph_child_address` check and added the
+        # `node_name_not_empty` error. This now rejects binman's
+        # "@<name>-SEQ" template nodes. Upstream has yet to update
+        # binman, so we use this workaround for now.
         + ''
           for f in scripts/Makefile.lib dts/upstream/Makefile; do
-            substituteInPlace "$f" --replace-fail -Wno-graph_child_address ""
+            substituteInPlace "$f" --replace-fail -Wno-graph_child_address -Eno-node_name_not_empty
           done
         '';
 
