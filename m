From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efivar: fix 32-bit
Date: Tue, 06 Oct 2026 12:15:00 +0000
Message-ID: <570857.patch.491a2ae2b244@nixpkgs.nixlore.dev>
In-Reply-To: <570857@nixpkgs.nixlore.dev>
References: <570857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570857/commits/491a2ae2b244efc60b11c0d3875e649691833486
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efivar/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ef/efivar/package.nix b/pkgs/by-name/ef/efivar/package.nix
index 12ebaf4a7500..0f34ab835401 100644
--- a/pkgs/by-name/ef/efivar/package.nix
+++ b/pkgs/by-name/ef/efivar/package.nix
@@ -40,6 +40,26 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/rhboot/efivar/commit/f521cd7f584c95d8308659ab9d89d750e2bd76da.patch";
       hash = "sha256-I19UIS0tNTsEipuoMQPlTEwih1RrYPz9Q4Wy98u1z0Q=";
     })
+  ]
+  # fix 32-bit builds
+  # Can remove once https://github.com/rhboot/efivar/pull/301 is merged
+  ++ lib.optionals stdenv.hostPlatform.is32bit [
+    (fetchpatch {
+      url = "https://github.com/rhboot/efivar/commit/a629c47059e76f971269b76f0f00cee2e991f427.patch";
+      hash = "sha256-qdl6EZ6/ovjUQQ7ViIkGQ2BP1eu4pnOwrezZKidSg5A=";
+    })
+    (fetchpatch {
+      url = "https://github.com/rhboot/efivar/commit/05aa7e2030acc2b0386972617dc76fcc268c79b1.patch";
+      hash = "sha256-CtodF4t2mHeJ6ajsuxljWsWwPovbISEfAAZJgc4gS0Y=";
+    })
+    (fetchpatch {
+      url = "https://github.com/rhboot/efivar/commit/41ebf550bb206aad6d82022d2f91e846b74bad04.patch";
+      hash = "sha256-fAVdtG8To6/pDKiGtvBaCd8rMYZTRh4Td7uVI8/42Rg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/rhboot/efivar/commit/3633172fdace9cd1b233eb997ad4128d102ae010.patch";
+      hash = "sha256-lQ/MQ9mwhaTzwnp9PNEYfn6TIC71kIhwGuKSSYdFheA=";
+    })
   ];
 
   makeFlags = [
@@ -56,7 +76,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/rhboot/efivar";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21Only;
-    # See https://github.com/NixOS/nixpkgs/issues/388309
-    broken = stdenv.hostPlatform.is32bit;
   };
 })
