From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildMozillaMach: use nss 3.115 for 143, 3.116 for 144
Date: Tue, 16 Sep 2025 15:23:09 +0000
Message-ID: <443469.patch.2986b198bfce@nixpkgs.nixlore.dev>
In-Reply-To: <443469@nixpkgs.nixlore.dev>
References: <443469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443469/commits/2986b198bfce5d25d0d440349958517ebef3b696
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-mozilla-mach/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 86d780979a72..834654bee746 100644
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
         else if (lib.versionAtLeast version "141") then
           nss_3_114
         else
