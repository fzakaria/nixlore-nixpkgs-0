From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.efl: fix cross compilation
Date: Tue, 20 Oct 2026 12:20:38 +0000
Message-ID: <576380.patch.f506df7a489d@nixpkgs.nixlore.dev>
In-Reply-To: <576380@nixpkgs.nixlore.dev>
References: <576380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576380/commits/f506df7a489d9cadae66b2ce574c50429a7c560e
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 78d7e04fc19e..567e5e838eee 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -69,6 +69,7 @@
   libxcb,
   zlib,
   directoryListingUpdater,
+  buildPackages,
 }:
 let
   lua = lua5_2_compat;
@@ -93,7 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     check
     wayland-scanner
-  ];
+  ]
+  # cross builds need native `eolian_gen`
+  ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) buildPackages.enlightenment.efl;
 
   buildInputs = [
     fontconfig
