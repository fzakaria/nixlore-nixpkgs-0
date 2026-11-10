From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixVersions.stable: nix_2_34 -> nix_2_35
Date: Tue, 10 Nov 2026 15:38:30 +0000
Message-ID: <586188.patch.621c1b2c6f4e@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188/commits/621c1b2c6f4e3f4ba2f10b39bacff982678a5267
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/installer/tools/nix-fallback-paths.nix  | 13 +++++++------
 pkgs/tools/package-management/nix/default.nix       |  2 +-
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/installer/tools/nix-fallback-paths.nix b/nixos/modules/installer/tools/nix-fallback-paths.nix
index a32500c387e9..f5b14cf54887 100644
--- a/nixos/modules/installer/tools/nix-fallback-paths.nix
+++ b/nixos/modules/installer/tools/nix-fallback-paths.nix
@@ -1,8 +1,9 @@
 {
-  x86_64-linux = "/nix/store/mw9ls4zxx884y7yq0a04ildfdjfy1vn2-nix-2.34.9";
-  i686-linux = "/nix/store/y9q903h9k6hdk5230hixhlqlx0wh0i6n-nix-2.34.9";
-  aarch64-linux = "/nix/store/5cdlr6bdwqmp9ivi0w6qvb630087c6rc-nix-2.34.9";
-  riscv64-linux = "/nix/store/4v6bq8gg3ihkicrz9pmngs4x6hz1c92j-nix-riscv64-unknown-linux-gnu-2.34.9";
-  x86_64-darwin = "/nix/store/lmasvik7mpjvbvrq9d0sn8nz4jsfrdg7-nix-2.34.9";
-  aarch64-darwin = "/nix/store/pn4s0w703yqnv2rygfr6m47hjh2ydkad-nix-2.34.9";
+  x86_64-linux = "/nix/store/wffw9p7v3h90fqqyvpy90vqzqwzsgi5x-nix-2.35.6";
+  i686-linux = "/nix/store/hdpf7a8nr5my4p7d19z5yjjjcgd8qbkg-nix-2.35.6";
+  aarch64-linux = "/nix/store/zx0m0733dkxas09bpcvcs020xbyd9z7i-nix-2.35.6";
+  riscv64-linux = "/nix/store/83z4az5q24kybjmhdvwcphbxrwnhi5qg-nix-riscv64-unknown-linux-gnu-2.35.6";
+  x86_64-darwin = "/nix/store/xw5rldifhwn28grh2ypqkxrhgxmyc2if-nix-2.35.6";
+  aarch64-darwin = "/nix/store/srl3pskvch04bpzv9gv6m4ga767knvf2-nix-2.35.6";
+  x86_64-freebsd = "/nix/store/44h22crc6pkpxf2i6g7n0pamvcffkc2n-nix-x86_64-unknown-freebsd-2.35.6";
 }
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 1bbeaa2ffcd0..6d2114919094 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -227,7 +227,7 @@ lib.makeExtensible (
       latest = self.nix_2_35;
 
       # Read ./README.md before bumping a major release
-      stable = addFallbackPathsCheck self.nix_2_34;
+      stable = addFallbackPathsCheck self.nix_2_35;
     }
     // lib.optionalAttrs config.allowAliases (
       lib.listToAttrs (
