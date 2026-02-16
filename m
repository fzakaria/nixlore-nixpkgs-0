From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] hadoop: replace recursiveUpdate with // for meta
Date: Mon, 16 Feb 2026 21:15:58 +0000
Message-ID: <491160.patch.f42d6c1cd469@nixpkgs.nixlore.dev>
In-Reply-To: <491160@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160/commits/f42d6c1cd46913bb0948adb7c52c863a45533e5d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `lib.recursiveUpdate` with `//` so that
`builtins.unsafeGetAttrPos` can find `meta.description` at its
definition site, making the `pos = __curPos` workaround unnecessary.
---
 pkgs/applications/networking/cluster/hadoop/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index e8ad1bb31291..e592740d8129 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -144,9 +144,7 @@ let
 
       passthru = { inherit tests; };
 
-      # The recursiveUpdate below breaks default meta.position, so manually override it.
-      pos = __curPos;
-      meta = lib.recursiveUpdate {
+      meta = {
         homepage = "https://hadoop.apache.org/";
         description = "Framework for distributed processing of large data sets across clusters of computers";
         license = lib.licenses.asl20;
@@ -165,7 +163,7 @@ let
         '';
         maintainers = with lib.maintainers; [ illustris ];
         platforms = lib.attrNames platformAttrs;
-      } (lib.attrByPath [ stdenv.system "meta" ] { } platformAttrs);
+      };
     });
 in
 {
