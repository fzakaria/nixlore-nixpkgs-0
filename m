From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] py-spy: add updateScript
Date: Tue, 04 Aug 2026 23:55:07 +0000
Message-ID: <549340.patch.3d9872bd0990@nixpkgs.nixlore.dev>
In-Reply-To: <549340@nixpkgs.nixlore.dev>
References: <549340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549340/commits/3d9872bd09909a4b958d60f33ada2f39a44c59a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py-spy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/py/py-spy/package.nix b/pkgs/by-name/py/py-spy/package.nix
index b49b32253836..7912f0d4a920 100644
--- a/pkgs/by-name/py/py-spy/package.nix
+++ b/pkgs/by-name/py/py-spy/package.nix
@@ -11,6 +11,9 @@
   # tests
   python3,
   versionCheckHook,
+
+  # passthru
+  nix-update-script,
 }:
 
 let
@@ -62,6 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Sampling profiler for Python programs";
     mainProgram = "py-spy";
