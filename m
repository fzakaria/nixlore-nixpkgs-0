From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: fix tests with zipdetails 4.008
Date: Mon, 05 Oct 2026 21:41:18 +0000
Message-ID: <570638.patch.bdb1b7c1ebee@nixpkgs.nixlore.dev>
In-Reply-To: <570638@nixpkgs.nixlore.dev>
References: <570638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570638/commits/bdb1b7c1ebeeae4b21841b479e2555f008c2723f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: included in unstable's version of diffoscope
---
 pkgs/by-name/di/diffoscope/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index ed57a4fb3175..5ded63a81945 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -23,6 +23,7 @@
   enableBloat ? true,
   enjarify,
   fetchurl,
+  fetchpatch,
   file,
   findutils,
   fontforge-fonttools,
@@ -126,6 +127,10 @@ python.pkgs.buildPythonApplication rec {
     # https://salsa.debian.org/reproducible-builds/diffoscope/-/merge_requests/166
     ./fix-tests-with-zipdetails-4.006.patch
     ./radare2.patch
+    (fetchpatch {
+      url = "https://salsa.debian.org/reproducible-builds/diffoscope/-/commit/1e32d8957aebc67addb6dd03ab03feeabbd4e188.patch";
+      hash = "sha256-09ELEsxz3ls2pCIBaPfk3OltWPDh/DaOmtf8g8Un61g=";
+    })
   ];
 
   postPatch = ''
