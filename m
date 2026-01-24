From: =?utf-8?q?Pedro_Magalh=C3=A3es?= <pedrojrmagalhaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igrep: fix build with gcc 15
Date: Sat, 24 Jan 2026 10:52:37 +0000
Message-ID: <483325.patch.34b312942417@nixpkgs.nixlore.dev>
In-Reply-To: <483325@nixpkgs.nixlore.dev>
References: <483325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483325/commits/34b3129424174feef90eb4df63125d212fce987a
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igrep/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ig/igrep/package.nix b/pkgs/by-name/ig/igrep/package.nix
index cf0e514e0af4..fc3738005a7d 100644
--- a/pkgs/by-name/ig/igrep/package.nix
+++ b/pkgs/by-name/ig/igrep/package.nix
@@ -19,6 +19,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-NZN9pB9McZkTlpGgAbxi8bwn+aRiPMymGmBLYBc6bmw=";
 
+  # Fix build with gcc 15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   passthru.tests = {
     version = testers.testVersion {
       package = igrep;
