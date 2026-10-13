From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildUBoot: skip dts/upstream substitution on U-Boot < 2024.07
Date: Tue, 13 Oct 2026 02:33:52 +0000
Message-ID: <573454.patch.bfbe1f79cfce@nixpkgs.nixlore.dev>
In-Reply-To: <573454@nixpkgs.nixlore.dev>
References: <573454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573454/commits/bfbe1f79cfcef9cbd949467d51cb4904123b9ce6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 890fbf71752c..c7fa4eb27049 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -89,6 +89,9 @@ let
         # binman, so we use this workaround for now.
         + ''
           for f in scripts/Makefile.lib dts/upstream/Makefile; do
+            # dts/upstream only exists since U-Boot 2024.07
+            # https://github.com/u-boot/u-boot/commit/dbe9334e5125efcf8a825e7c5c924e2780e609e3
+            [ -e "$f" ] || continue
             substituteInPlace "$f" --replace-fail -Wno-graph_child_address -Eno-node_name_not_empty
           done
         '';
