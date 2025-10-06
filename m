From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] touchegg: patch build with cmake 4
Date: Mon, 06 Oct 2025 06:37:45 +0000
Message-ID: <449040.patch.a725e6bbe895@nixpkgs.nixlore.dev>
In-Reply-To: <449040@nixpkgs.nixlore.dev>
References: <449040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449040/commits/a725e6bbe8954da01abc7939924bb7ab206ef055
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/308196512/nixlog/3/tail
---
 pkgs/by-name/to/touchegg/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index ec656497f6f5..b4326dfb0f1c 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -26,7 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7LJ5gD2e6e4edKDabqmsiXTdNKJ39557Q4sEGWF8H1U=";
   };
 
-  patches = lib.optionals withPantheon [
+  patches = [
+    (fetchpatch {
+      name = "cmake-4-support.patch";
+      url = "https://github.com/JoseExposito/touchegg/commit/953c4227253d91c73f5ce46f89947262ebf45b18.patch";
+      hash = "sha256-q/rKXLN8wqisw3QfqEtu1ZaJonOYzkYLFRECNYB620g=";
+    })
+  ]
+  ++ lib.optionals withPantheon [
     # Required for the next patch to apply
     # Reverts https://github.com/JoseExposito/touchegg/pull/603
     (fetchpatch {
