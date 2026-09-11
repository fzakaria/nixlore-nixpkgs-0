From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] dhtbsign: fix cross compile
Date: Fri, 11 Sep 2026 18:46:30 +0000
Message-ID: <562365.patch.b38230e97d94@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/b38230e97d942a0b933f3a57d0b0d5c241ee083b
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/dh/dhtbsign/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dh/dhtbsign/package.nix b/pkgs/by-name/dh/dhtbsign/package.nix
index d08aac80dae5..1ccab2c3d5e2 100644
--- a/pkgs/by-name/dh/dhtbsign/package.nix
+++ b/pkgs/by-name/dh/dhtbsign/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation {
     ]
   );
 
+  makeFlags = [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "CC=cc"
+  ];
+
   # Unstream has an install target, but installs dhtbsign as `$out/bin`
   # instead of `$out/bin/dhtbsign`
   installPhase = ''
