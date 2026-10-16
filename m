From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: mark 7.1.3 as insecure
Date: Fri, 16 Oct 2026 17:55:53 +0000
Message-ID: <574922.patch.370f557684c7@nixpkgs.nixlore.dev>
In-Reply-To: <574922@nixpkgs.nixlore.dev>
References: <574922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574922/commits/370f557684c72f565c38b5407efe3ae59c4891c7
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the list from
https://zammad.com/en/product/releases/7-2-1#downloads which had two
typos, that I fixed manually. Probably not needed to list all the
advisories, but won't hurt.

As discussed in https://github.com/NixOS/nixpkgs/pull/568263

Not-cherry-picked-because: master is being updated to a fixed version instead
---
 pkgs/by-name/za/zammad/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 03d40e7ea395..0b797de57938 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -138,6 +138,36 @@ stdenvNoCC.mkDerivation {
     description = "Web-based, open source user support/ticketing solution";
     homepage = "https://zammad.org";
     license = lib.licenses.agpl3Plus;
+    knownVulnerabilities = [
+      "Zammad 7.1.3 is affected by several vulnerabilities, fixed in the newer version 7.2.2 that is available in nixos-unstable and won't be backported."
+      "GHSA-79wh-8g2f-xj2c"
+      "GHSA-f3qr-94c2-7mx2"
+      "GHSA-gvvq-mfj3-g56x"
+      "GHSA-852x-r9wm-4v5j"
+      "GHSA-fhq9-h46w-68hg"
+      "GHSA-g9f6-7w7h-99f7"
+      "GHSA-7622-vcx5-885g"
+      "GHSA-23hj-h8w6-rgm3"
+      "GHSA-qvmq-j8hm-2mmc"
+      "GHSA-h5pm-rjvp-fr47"
+      "GHSA-x777-frqf-7w45"
+      "GHSA-jhhg-q69j-35wq"
+      "GHSA-fqh9-pvgg-jgpw"
+      "GHSA-f8x4-5mjf-mc32"
+      "GHSA-xq4h-fjvm-m7x4"
+      "GHSA-8rr9-v56q-rcq9"
+      "GHSA-87pp-7pxh-xfcg"
+      "GHSA-hrpc-pjjc-v9vg"
+      "GHSA-x3fm-p95w-xj7v"
+      "GHSA-r4xq-6xg5-72p7"
+      "GHSA-jr3g-8mch-9vrf"
+      "GHSA-hpwv-2cr4-rqpf"
+      "GHSA-8xp6-vq6v-xrfj"
+      "GHSA-mf8g-36j9-x25g"
+      "GHSA-32f8-x62f-599m"
+      "GHSA-5qm6-wgv7-2344"
+      "GHSA-4r9g-r4wx-44p6"
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
