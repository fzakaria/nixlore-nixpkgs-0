From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: 7.0.2 -> 7.0.2-unstable-2026-11-27
Date: Fri, 27 Nov 2026 15:04:18 +0000
Message-ID: <594216.patch.04a687180ea5@nixpkgs.nixlore.dev>
In-Reply-To: <594216@nixpkgs.nixlore.dev>
References: <594216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594216/commits/04a687180ea518233688dcfe4c0b5cb2c1f40e67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
(cherry picked from commit 510fff7ce25632c495cfe3a9c6fc2ef1691aa99e)
---
 pkgs/by-name/in/incus/lts.nix | 137 +---------------------------------
 1 file changed, 4 insertions(+), 133 deletions(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 2304cb101a0c..866768ab0b5a 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,137 +1,8 @@
 import ./generic.nix {
-  hash = "sha256-LYQ7PFYLjXGqztovhvfJ9XR7xpinPvMvKZgiqsAUvbc=";
-  version = "7.0.2";
-  vendorHash = "sha256-huplVEZrpV5jI2nXJcmtFeY5SPDBSYwoZ1EtvEUY5Q0=";
-  patches = fetchpatch: [
-    # incusd/instance/lxc: Reject line breaks in LXC config values
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/e933b9f920e16af8932c30d4565e293675828dc1.patch";
-      hash = "sha256-ytJM4vhmmVuMZvoYrjjXuJcXojmyxLiGEt1HKXG8MeY=";
-      name = "GHSA-3wxw-5gh2-j2x2.1.patch";
-    })
-    # incusd/instance/lxc: Only parse config.json for OCI containers
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/084e2d482010fa9b86d20c21312bdeffa8099d31.patch";
-      hash = "sha256-IEmcercBGbTsj+7ws2ThDayBlEoH2Y5/f3nSi/QCILw=";
-      name = "GHSA-3wxw-5gh2-j2x2.2.patch";
-    })
-    # incusd/instance/lxc: Keep loader variables out of the forklxc environment
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/e00b75d4ac0393ab46eecd07a7c7abfb697c89f0.patch";
-      hash = "sha256-iayuWDj891XOFgVazMblQULCsAPJW9NXh/QOWan6wxM=";
-      name = "GHSA-3wxw-5gh2-j2x2.3.patch";
-    })
-    # incusd/dev_incus: Anchor the cgroup based monitor detection
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/83eaa5e19345a4719df46bcdb2850547d069b88e.patch";
-      hash = "sha256-5bCdkiKjIMezelVBzWiMcxgs9TCRsmlhcDjQZwCQ4FA=";
-      name = "GHSA-v736-5xp3-jghf.patch";
-    })
-    # incusd: Check resource creation against the effective project
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/929041ead77a385d7318e001403d36520fb75b93.patch";
-      hash = "sha256-MuMCCQMiRBZQQfICAggYNvCk0bpvEMTSmg5WpbpWimk=";
-      name = "GHSA-5c64-j5m6-8433.patch";
-    })
-    # incusd/auth/tls: Restrict inherited reads to the certificate's projects
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/131d0f6dcd755bd52957a1a1d25d7930c844420d.patch";
-      hash = "sha256-IknnK/5YMQmrntjYWjAWacpxaZWWYVP4fMPAjTSqxwY=";
-      name = "GHSA-8r3h-vc36-6xpx.patch";
-    })
-    # incusd/operations: Protect token operations from events and cancellation
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/150b8c512f6fc00034b3324406dbf6a4edb3dc52.patch";
-      hash = "sha256-07+/mpq9GBLEOIomDVPVNPelAIr43LcS9xMX925jY9I=";
-      name = "GHSA-cwg9-8mc4-hf7j.patch";
-    })
-    # incusd/storage/s3: Verify signed payloads without buffering
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/2b589bc682c9e5c76a2947d9cad993035c503277.patch";
-      hash = "sha256-tZz43cqb1vDmR3+KnFYrDvY8SMs5DVViRgH2hOWZy24=";
-      name = "GHSA-8mgx-h4v8-xqv2.patch";
-    })
-    # incusd/storage: Validate dependent volumes received through migration
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/104-GHSA-q9fc-p923-6vp7.patch";
-      hash = "sha256-MPq38ZQtoVFvGYIsB5ZKdh0ZDsXepJpYQZaQiKDllTk=";
-      name = "GHSA-q9fc-p923-6vp7.patch";
-    })
-    # incusd/storage: Validate snapshot names from the backup index on import
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/f7a97ee92b10e1b2bc3118453e9c0089d2dc17df.patch";
-      hash = "sha256-HdjlSa9Y0Gajb4GBc15Wl31m2jxM7Hcm7EC57a9wxXk=";
-      name = "GHSA-p45f-gqqj-6qq3.patch";
-    })
-    # incusd: Only trust the key-proven client certificate
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/102a-cherry-pick-CheckTrustStateIssuer.patch";
-      hash = "sha256-QLR6mW9gs3TegabKMZErprBhwvNWXsL7sXxYmWlWB2o=";
-    })
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/102b-GHSA-xg75-xf37-cph9.patch";
-      hash = "sha256-DQdddXdXnS6U5sjz7zjC8jMwsxa3+Fc+Q5tFKH1QS6k=";
-      name = "GHSA-xg75-xf37-cph9.patch";
-    })
-    # incusd/dev_incus: Pin image export to the instance's project
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/00bb61411e5df26a866288482363e3baf75da563.patch";
-      hash = "sha256-hXup/fYYoxM+k5mkTVz0dCAhOAGenXk/FyA/99UGRRc=";
-      name = "GHSA-f7xp-22ph-v444.patch";
-    })
-    # incusd/events: Restrict network-acl events to privileged viewers
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/ed41dec85ffde702bad04270eb9ed844a64acf79.patch";
-      hash = "sha256-BDXTIaQrRXkibyjd6ep88/MnPnj/DxMB2yA/faqJwbQ=";
-      name = "GHSA-9f75-5fjw-5jvv.patch";
-    })
-    # incusd/instance/lxc: Allocate an idmap when none is set at start
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/e23bcb8b7e1dd223140668a67907b3312c562f42.patch";
-      hash = "sha256-tdBGAcolz6RgdStHU7rVpGqEsQKlUvIofUlObnOa+bg=";
-      name = "GHSA-9c46-v3hw-v6m8.patch";
-    })
-    # incusd: Authorize effective project on resource creation
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/c738b760352413c48c58bd1fbe7bd27ab41c84c1.patch";
-      hash = "sha256-tfrSMkjuK+bRIrjPSEWPal4rSA8MZuCWk4Ky7weMYoA=";
-      name = "GHSA-jcw9-v2ff-8m79.patch";
-    })
-    # incusd: Fix cross-project disclosure in recursive and all-projects listings
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/9721b743bc89baebeb3e0a7a2a306c924256a8c7.patch";
-      hash = "sha256-sKO8ibBLGL3hUg6uBZNDCt32gWPUdxc7ir/3XY4IQrk=";
-      name = "GHSA-pf5w-m8m6-5265.patch";
-    })
-    # incusd/storage: Strip non-regular files from instance metadata
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/724ab0fee1a85b5f741fe58b3e432c5f6b4ef414.patch";
-      hash = "sha256-IQTS1+txrJR/E97rgMOczMDjVA9IbHdZDN/Lp6eWM00=";
-      name = "GHSA-5pgx-q9xx-j3qv.patch";
-    })
-    # incusd/instance/qemu: Confine NBD migration sockets to the run directory
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/108a-cherry-pick-helpers.patch";
-      hash = "sha256-iDVkR9aw2n9MVdqEuAGFaA8Rf9T4y0DVMmuSbOhpThI=";
-    })
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/108b-GHSA-3rgf-297m-775x.patch";
-      hash = "sha256-2CL6Rcos94L1wMQKNobsA84eVJi67rFn8Xu14rfyYdI=";
-      name = "GHSA-3rgf-297m-775x.patch";
-    })
-    # incusd: Reject null snapshot entries on backup import
-    (fetchpatch {
-      url = "https://github.com/lxc/incus/commit/dcc80425594819ee1978110aa0071453308f6fa9.patch";
-      hash = "sha256-xxcYsCB4yMfFvge1m6egLoE378fWm4lJ085fiafbM5c=";
-      name = "GHSA-x6pw-mh5w-pq73.patch";
-    })
-    # incusd/operations: Keep websocket secrets out of events and queries
-    (fetchpatch {
-      url = "https://salsa.debian.org/go-team/packages/incus/-/raw/380a16d82b8688d45a6693a7cf42fafb9fbba606/debian/patches/110-GHSA-h2j8-4crh-vhfc.patch";
-      hash = "sha256-/ob+k/eVhuXvSkkk/sErQhtLhLbMfvr102vquUAK/R0=";
-      name = "GHSA-h2j8-4crh-vhfc.patch";
-    })
-  ];
+  hash = "sha256-sq2Ed07yPlOuO7l29v7T6zb1ZVeBfbA6z14+jxQ7K4E=";
+  version = "7.0.2-unstable-2026-11-27";
+  vendorHash = "sha256-n4b6XAmkrO4Mgd05cr1apcRCC1eKeRsZTX0AKvWcX8Q=";
+  rev = "11c8e7c9620c1e282d87e0e26ea04a20dd06fa46";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex=^v(7\\.0\\.[0-9]+)$"
