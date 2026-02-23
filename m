From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] haskell.packages.ghc914.doctest-parallel: fix build with patch
Date: Mon, 23 Feb 2026 22:20:28 +0000
Message-ID: <493468.patch.0652b232438f@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/0652b232438f0ffa6691d3ecd833ba283a7cde10
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72f81ad75852..0c4778ca5e27 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1161,6 +1161,20 @@ with haskellLib;
   # https://github.com/ndmitchell/shake/issues/804
   shake = dontCheck super.shake;
 
+  # https://github.com/martijnbastiaan/doctest-parallel/pull/99
+  doctest-parallel = lib.pipe super.doctest-parallel [
+    (appendPatch (fetchpatch {
+      name = "ghc-9.14-fixes";
+      url = "https://github.com/martijnbastiaan/doctest-parallel/commit/f3a40202ef8d2d4927dae706bf89f11b2800202d.patch";
+      sha256 = "sha256-mKF/hpMXWq5meiBHNbIKAz6c33DWE7zzHkS+Hgl5uX4";
+    }))
+    (overrideCabal (drv: {
+      # Revision change is not present in PR target branch
+      editedCabalFile = null;
+      revision = null;
+    }))
+  ];
+
   # https://github.com/nushio3/doctest-prop/issues/1
   doctest-prop = dontCheck super.doctest-prop;
 
