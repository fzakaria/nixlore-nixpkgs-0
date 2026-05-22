From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnat16Packages.gnatcoll-core: fix build
Date: Fri, 22 May 2026 17:38:01 +0000
Message-ID: <523094.patch.9c940973d48d@nixpkgs.nixlore.dev>
In-Reply-To: <523094@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094/commits/9c940973d48d3a41580352bfbd6768fa8dc891db
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AdaCore/gnatcoll-core/commit/b266466e0a05b30615ec43d72782c345470455b9
---
 pkgs/development/ada-modules/gnatcoll/core.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
index 4e8e8b6c2e8e..90a1fb025365 100644
--- a/pkgs/development/ada-modules/gnatcoll/core.nix
+++ b/pkgs/development/ada-modules/gnatcoll/core.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/AdaCore/gnatcoll-core/commit/515db1c9f1eea8095f2d9ff9570159a78c981ec6.patch";
       sha256 = "1ghnkhp5fncb7qcmf59kyqvy0sd0pzf1phnr2z7b4ljwlkbmcp36";
     })
+    # Fix compilation with GNAT 16
+    (fetchpatch2 {
+      name = "gnatcoll-core-gnat-16.patch";
+      url = "https://github.com/AdaCore/gnatcoll-core/commit/b266466e0a05b30615ec43d72782c345470455b9.patch?full_index=1";
+      hash = "sha256-rG0D1y2dbXA2M2Arnto+f7iAhg3yCfTPDbDRN+pMJKQ=";
+    })
   ];
 
   postPatch = ''
