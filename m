From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildMozillaMach: use nss 3.115 for 143, 3.116 for 144
Date: Mon, 15 Sep 2025 21:19:30 +0000
Message-ID: <443267.patch.0989e9e44d9d@nixpkgs.nixlore.dev>
In-Reply-To: <443267@nixpkgs.nixlore.dev>
References: <443267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443267/commits/0989e9e44d9d2fa99f7b47f9391a0f92eb7515d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2986b198bfce5d25d0d440349958517ebef3b696)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 8dc3dd3b9e40..3c3c0063449b 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -90,6 +90,7 @@ in
   nspr,
   nss_esr,
   nss_3_114,
+  nss_3_115,
   nss_latest,
   onnxruntime,
   pango,
@@ -573,8 +574,10 @@ buildStdenv.mkDerivation {
       xorg.xorgproto
       zlib
       (
-        if (lib.versionAtLeast version "143") then
+        if (lib.versionAtLeast version "144") then
           nss_latest
+        else if (lib.versionAtLeast version "143") then
+          nss_3_115
         else if (lib.versionAtLeast version "129") then
           nss_3_114
         else
