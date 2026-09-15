From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskellPackages.proto3-wire: apply bound patches
Date: Tue, 15 Sep 2026 14:04:47 +0000
Message-ID: <563594.patch.e40ee4b4fa24@nixpkgs.nixlore.dev>
In-Reply-To: <563594@nixpkgs.nixlore.dev>
References: <563594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563594/commits/e40ee4b4fa245ce7db4f10efe7ab2436de1686b0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 965bbfda840e..213611a8ee5a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2769,6 +2769,21 @@ with haskellLib;
   # https://github.com/google/proto-lens/issues/403
   proto-lens-arbitrary = doJailbreak super.proto-lens-arbitrary;
 
+  proto3-wire = appendPatches [
+    # https://github.com/awakesecurity/proto3-wire/pull/118/ krank:ignore-line
+    (fetchpatch {
+      name = "allow-ghc-9.14.patch";
+      url = "https://github.com/awakesecurity/proto3-wire/commit/ee308eab2a89111df6869304d358eaf7c15e591b.patch";
+      sha256 = "sha256-Hqr2gWIGrloAOiEovQ3JeDQme9hpWkzz89sO2sEBUss";
+    })
+    # https://github.com/awakesecurity/proto3-wire/pull/117/ krank:ignore-line
+    (fetchpatch {
+      name = "allow-doctest-25.patch";
+      url = "https://github.com/awakesecurity/proto3-wire/commit/225aaba3d055c969decc0ccf021836858eb01e6c.patch";
+      sha256 = "sha256-1huPp564w1YKJSslBB9Uxx0CI2ECtZ3x8Ao1LT9qB1M";
+    })
+  ] super.proto3-wire;
+
   # 2024-07-27: building test component requires non-trivial custom build steps
   # https://github.com/awakesecurity/proto3-suite/blob/bec9d40e2767143deed5b2d451197191f1d8c7d5/nix/overlays/haskell-packages.nix#L311
   proto3-suite = lib.pipe super.proto3-suite [
