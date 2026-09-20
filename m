From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brutecraber: mark as broken on darwin
Date: Sun, 20 Sep 2026 00:11:57 +0000
Message-ID: <565078.patch.713803611829@nixpkgs.nixlore.dev>
In-Reply-To: <565078@nixpkgs.nixlore.dev>
References: <565078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565078/commits/71380361182975d74d9248058766d63bb048ce06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutecraber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/brutecraber/package.nix b/pkgs/by-name/br/brutecraber/package.nix
index 9fb26b983837..5fffc6a2d796 100644
--- a/pkgs/by-name/br/brutecraber/package.nix
+++ b/pkgs/by-name/br/brutecraber/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   nix-update-script,
   ocl-icd,
@@ -36,5 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "brutecraber";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
