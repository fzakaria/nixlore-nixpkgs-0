From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: 7.6.0 -> 7.7.0
Date: Fri, 27 Nov 2026 13:15:34 +0000
Message-ID: <594091.patch.86a31e50b0fd@nixpkgs.nixlore.dev>
In-Reply-To: <594091@nixpkgs.nixlore.dev>
References: <594091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594091/commits/86a31e50b0fdb2a44639491a095a8c1d559683f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v7.7.0

Fixes: GHSA-23fc-ggg4-5r2r (Moderate)
Fixes: GHSA-25w7-6vhq-9xqg
Fixes: GHSA-28m6-7v43-rr8m (Critical)
Fixes: GHSA-37v2-35hc-m379 (High)
Fixes: GHSA-3c9p-936j-gv99 (Moderate)
Fixes: GHSA-3jgx-fpg2-x499 (Moderate)
Fixes: GHSA-42x8-664j-84w8 (Critical)
Fixes: GHSA-4375-qwr5-8vjj (Critical)
Fixes: GHSA-44g3-g988-46rg (High)
Fixes: GHSA-48vp-j46r-q79m (High)
Fixes: GHSA-4j59-4pqh-f3qm (High)
Fixes: GHSA-537m-jhcr-hxmm (Moderate)
Fixes: GHSA-5jh2-v77p-jr6q
Fixes: GHSA-5pf7-5wqc-rp52 (High)
Fixes: GHSA-63p9-v6jg-fvvp (High)
Fixes: GHSA-6g98-m9m8-cggj (High)
Fixes: GHSA-7643-2vqq-56p3 (Moderate)
Fixes: GHSA-8553-6xmq-7g3g (High)
Fixes: GHSA-8m9x-vx2q-7f9q (High)
Fixes: GHSA-92jx-73cc-wf5v (Moderate)
Fixes: GHSA-992p-fqxp-43w6 (Critical)
Fixes: GHSA-9m5m-cr24-m367 (Critical)
Fixes: GHSA-9pvj-5r2h-r873 (Moderate)
Fixes: GHSA-chhj-pwx6-9cx3 (Moderate)
Fixes: GHSA-cm79-v2v8-5grh (Critical)
Fixes: GHSA-cp5w-98j2-x2hv (High)
Fixes: GHSA-cwm9-v375-rgvv (Moderate)
Fixes: GHSA-cxqx-x785-5926 (Moderate)
Fixes: GHSA-f5f6-6x9q-gh3f
Fixes: GHSA-f886-r3x9-fp2r
Fixes: GHSA-fg2p-r659-c4q8 (Critical)
Fixes: GHSA-gg58-ppxh-6h48 (High)
Fixes: GHSA-hfwr-h8hx-pw2g
Fixes: GHSA-hm9p-jjr8-3jp8 (Critical)
Fixes: GHSA-hw96-p258-g4jg (Critical)
Fixes: GHSA-j5qp-xv8h-whfp (High)
Fixes: GHSA-m976-4gjw-7vhp
Fixes: GHSA-mmh3-jfjc-6vc2 (Critical)
Fixes: GHSA-p8fx-6xxm-25wh (High)
Fixes: GHSA-r69f-pwfc-cwrr (High)
Fixes: GHSA-r69q-f272-2qmr (Moderate)
Fixes: GHSA-v855-hxm9-5pwg (Moderate)
Fixes: GHSA-wgg4-rrw6-c64w (High)
Fixes: GHSA-whqq-3g5w-5p5w (High)
Fixes: GHSA-wm96-rxh7-f5w2 (High)
Fixes: GHSA-xw8w-vwh3-9w5v (Critical)
(cherry picked from commit cbd76099adebe642070561ab038db0ba58f1e0a6)
---
 pkgs/by-name/in/incus/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index b6915564ee97..b494a43f7013 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,19 +1,7 @@
 import ./generic.nix {
-  hash = "sha256-JO6qZvsy3EcMYVXF3SjQljOSAEG1RlQTK+eiQIT9c1s=";
-  version = "7.6.0";
-  vendorHash = "sha256-3T3NXH3GVfn1K6dfObOji4GCkcYzio8yRfdV5nyOAtE=";
-  patches = fetchpatch: [
-    # client: Only probe Unix sockets when several exist
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/d34562e45efe62c8c31523f7c82a508d13f68219.patch";
-      hash = "sha256-HrnNuMb9vw5Na97UiZZujdHekTkUOsKnowiHyMBqp5Q=";
-    })
-    # incus-user: Serialize user setup across connections
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/ef9a103401c19d26a3def929c310eadfa376bfea.patch";
-      hash = "sha256-cTsf+FvG1inYfZDIZAfP61K1YJ3gmUZj5yfkyxL7D54=";
-    })
-  ];
+  hash = "sha256-00qJ5OFGET00/8jTz2a+8lnQsvvFPxn0YBidAgP9mEI=";
+  version = "7.7.0";
+  vendorHash = "sha256-dPzySn5BTeGXpWnoM8wS4DcOQM+LE51aUi4eoZoWWkc=";
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
