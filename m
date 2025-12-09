From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muon: use more `finalPackage`
Date: Tue, 09 Dec 2025 14:29:57 +0000
Message-ID: <469303.patch.9e1613a61ce7@nixpkgs.nixlore.dev>
In-Reply-To: <469303@nixpkgs.nixlore.dev>
References: <469303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469303/commits/9e1613a61ce782beaf21e3d90e6021a588c65581
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index dd760d4519f4..6483f070b534 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -18,7 +18,6 @@
   # tests
   runTests ? false,
   gettext,
-  muon,
   nasm,
   pkg-config,
   python3,
@@ -183,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # tests are run here in package tests, rather than enabling doCheck by
   # default, to reduce the number of required dependencies.
-  passthru.tests.test = (muon.overrideAttrs { pname = "muon-tests"; }).override {
+  passthru.tests.test = (finalAttrs.finalPackage.overrideAttrs { pname = "muon-tests"; }).override {
     buildDocs = false;
     embedSamurai = true;
     runTests = true;
