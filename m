From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] x265: enable strictDeps
Date: Thu, 26 Nov 2026 21:20:38 +0000
Message-ID: <593853.patch.14f50a13e5ea@nixpkgs.nixlore.dev>
In-Reply-To: <593853@nixpkgs.nixlore.dev>
References: <593853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593853/commits/14f50a13e5ea7030d4b2152012156c4815fd9679
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 600f92ba1e9a..16060ae7d436 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -88,8 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     nasm
-  ]
-  ++ lib.optionals numaSupport [ numactl ];
+  ];
+
+  buildInputs = lib.optionals numaSupport [ numactl ];
+
+  strictDeps = true;
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_ALPHA" true)
