From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cagebreak: add passthru update script
Date: Tue, 20 Oct 2026 01:39:22 +0000
Message-ID: <576191.patch.71ee63727fbd@nixpkgs.nixlore.dev>
In-Reply-To: <576191@nixpkgs.nixlore.dev>
References: <576191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576191/commits/71ee63727fbd5df84ea0afada78d3feb1d59da86
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagebreak/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index eed7ab693f65..d03c06c39067 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -13,6 +13,7 @@
   meson,
   ninja,
   nixosTests,
+  nix-update-script,
   pango,
   pixman,
   pkg-config,
@@ -93,5 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cagebreak";
   };
 
-  passthru.tests.basic = nixosTests.cagebreak;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.basic = nixosTests.cagebreak;
+  };
 })
