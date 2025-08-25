From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] buildMozillaMach: use nss_3_114 as needed
Date: Mon, 25 Aug 2025 21:07:08 +0000
Message-ID: <436887.patch.7b1e6e9b96b6@nixpkgs.nixlore.dev>
In-Reply-To: <436887@nixpkgs.nixlore.dev>
References: <436887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436887/commits/7b1e6e9b96b621cb6ab954423c5370f881916dba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in https://github.com/NixOS/nixpkgs/pull/435118, Firefox
versions prior to 143 crash when used with nss 3.115.

(cherry picked from commit d3140d859652cfee7139dabe36cd972cf31d9974)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 953f4a5b1cbb..8afe2e434322 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -89,6 +89,7 @@ in
   nasm,
   nspr,
   nss_esr,
+  nss_3_114,
   nss_latest,
   onnxruntime,
   pango,
@@ -555,7 +556,12 @@ buildStdenv.mkDerivation {
       xorg.xorgproto
       zlib
       (
-        if (lib.versionAtLeast version "129") then nss_latest else nss_esr # 3.90
+        if (lib.versionAtLeast version "143") then
+          nss_latest
+        else if (lib.versionAtLeast version "129") then
+          nss_3_114
+        else
+          nss_esr # 3.90
       )
     ]
     ++ lib.optional alsaSupport alsa-lib
