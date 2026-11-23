From: "Mr-Stoneman" <mrstoneman@sten.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: fix nh on 26.05
Date: Mon, 23 Nov 2026 08:44:45 +0000
Message-ID: <592022.patch.f2a7633d72e5@nixpkgs.nixlore.dev>
In-Reply-To: <592022@nixpkgs.nixlore.dev>
References: <592022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592022/commits/f2a7633d72e50cdfbb9563dab61b2310c6bea0dc
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index a9d7c304ef8d..22d02e03010a 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   sqlite,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
   buildPackages,
   sudo,
@@ -24,6 +25,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-MZk0y+/pHzZahqL162aLfTaHaeNVa4rONRyRFnPPsGs=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "Fall back to systemd-run --pipe before systemd 261";
+      url = "https://github.com/nix-community/nh/pull/878.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-O/Bv2n6JnBN/QbgH2ND4IFvnAUzFn9ykAI9ptcZ4k/E=";
+    })
+  ];
+
   __structuredAttrs = true;
 
   cargoBuildFlags = [
