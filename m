From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.fieldopt: fix build
Date: Tue, 08 Dec 2026 09:43:33 +0000
Message-ID: <599147.patch.cc1c143790b0@nixpkgs.nixlore.dev>
In-Reply-To: <599147@nixpkgs.nixlore.dev>
References: <599147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599147/commits/cc1c143790b0e141d87da5e76527eb163e5368ca
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..cf2c2b8f4c6e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -734,6 +734,10 @@ let
     ];
     fftw = [ pkgs.pkg-config ];
     fftwtools = [ pkgs.pkg-config ];
+    fieldopt = with pkgs; [
+      cargo
+      rustc
+    ];
     fingerPro = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     fio = with pkgs; [
       cargo
