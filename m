From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages.network: skip flaky ResourceVanished test
Date: Sat, 21 Nov 2026 12:32:03 +0000
Message-ID: <591265.patch.5b6a47ee49f7@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5b6a47ee49f7cf1082c45033a2d33055bfd50437
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56b0cb8014bb..b9e0aa671f65 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -646,6 +646,15 @@ with haskellLib;
   # Fixed upstream, but unreleased: https://github.com/fumieval/mason/pull/14
   mason = (warnAfterVersion "0.2.6") (doJailbreak super.mason);
 
+  network = overrideCabal (drv: {
+    # Presumably flaky test added in 3.2.13.0 already fails in connect, reliably on busy machines
+    # https://github.com/haskell/network/issues/666
+    testFlags = drv.testFlags or [ ] ++ [
+      "--skip"
+      "/Network.Socket/a connection the peer resets/is reported as ResourceVanished/"
+    ];
+  }) super.network;
+
   # Missing test file https://gitlab.com/dpwiz/hs-jpeg-turbo/-/issues/1
   jpeg-turbo = dontCheck super.jpeg-turbo;
   JuicyPixels-jpeg-turbo = dontCheck super.JuicyPixels-jpeg-turbo;
