From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/61] rpm: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:32 +0000
Message-ID: <447364.patch.46efd7786aea@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/46efd7786aead34e49ed60d5eb2f604ed232b0bd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 49f144d390ba..343004ddc324 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -19,7 +19,6 @@
   sqlite,
   zstd,
   libcap,
-  apple-sdk_13,
   darwinMinVersionHook,
   openssl,
   #, libselinux
@@ -90,10 +89,6 @@ stdenv.mkDerivation rec {
     libcap
     audit
     systemd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_13
-    (darwinMinVersionHook "13.0")
   ];
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
