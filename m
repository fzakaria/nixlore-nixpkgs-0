From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmod: fix build with system zstd
Date: Sat, 07 Nov 2026 15:58:33 +0000
Message-ID: <584549.patch.e933d7656bb2@nixpkgs.nixlore.dev>
In-Reply-To: <584549@nixpkgs.nixlore.dev>
References: <584549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584549/commits/e933d7656bb25416a44b30904f2976707e0fe663
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 3ebec998ab4d..9545fc570224 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -6,10 +6,12 @@
   git,
   imagemagick,
   openmw,
+  pkg-config,
   python3Packages,
   rustPlatform,
   tes3cmd,
   tr-patcher,
+  zstd,
 }:
 
 let
@@ -29,9 +31,12 @@ let
     cargoHash = "sha256-KVs1LqwsfWaQb91mhlyKMAh0uDEDDAJHsUSLMIfJq18=";
 
     nativeBuildInputs = [
+      pkg-config
       python3Packages.python
     ];
 
+    buildInputs = [ zstd ];
+
     doCheck = false;
   };
 
