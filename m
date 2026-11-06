From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ikill: drop
Date: Fri, 06 Nov 2026 15:29:21 +0000
Message-ID: <584052.patch.ce6f7bc6acc2@nixpkgs.nixlore.dev>
In-Reply-To: <584052@nixpkgs.nixlore.dev>
References: <584052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584052/commits/ce6f7bc6acc23507cedf7116fac4c0fc20a11476
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ik/ikill/package.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/ik/ikill/package.nix

diff --git a/pkgs/by-name/ik/ikill/package.nix b/pkgs/by-name/ik/ikill/package.nix
deleted file mode 100644
index 1e19b3f531b9..000000000000
--- a/pkgs/by-name/ik/ikill/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "ikill";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "pombadev";
-    repo = "ikill";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hOQBBwxkVnTkAZJi84qArwAo54fMC0zS+IeYMV04kUs=";
-  };
-
-  cargoHash = "sha256-Xbl9cQKWxtwNQqWW41mQrVAsvMLUkTb0irDLD/XstMI=";
-
-  meta = {
-    description = "Interactively kill running processes";
-    homepage = "https://github.com/pombadev/ikill";
-    maintainers = with lib.maintainers; [ zendo ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "ikill";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..3378e1e7fb3e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1260,6 +1260,7 @@ mapAliases {
   ibm-sw-tpm2 = throw "ibm-sw-tpm2 has been removed, as it was broken"; # Added 2025-08-25
   icu69 = throw "ICU 69 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   igvm-tooling = throw "'igvm-tooling' has been removed as it is poorly maintained upstream and a dependency has been marked insecure."; # Added 2025-09-03
+  ikill = throw "'ikill' has been removed as it was unmaintained upstream"; # Added 2026-11-06
   ikos = throw "ikos has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   ilmbase = throw "'ilmbase' has been removed as it was unmaintained upstream and has several known vulnerabilities"; # Added 2026-08-28
   imagemagick6 = throw "'imagemagick6' was removed because it is outdated. Use 'imagemagick' instead."; # added 2026-02-27
