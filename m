From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ip2unix: fix build by using python313Packages
Date: Mon, 13 Jul 2026 11:09:39 +0000
Message-ID: <541395.patch.79a589006c97@nixpkgs.nixlore.dev>
In-Reply-To: <541395@nixpkgs.nixlore.dev>
References: <541395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541395/commits/79a589006c97368f29b0f43b61744ef5b1964307
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ip/ip2unix/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/ip2unix/package.nix b/pkgs/by-name/ip/ip2unix/package.nix
index 78f9d591a9eb..5476d8ad43e7 100644
--- a/pkgs/by-name/ip/ip2unix/package.nix
+++ b/pkgs/by-name/ip/ip2unix/package.nix
@@ -2,13 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
   yaml-cpp,
   systemd,
-  python3Packages,
+  python313Packages,
   asciidoc,
   libxslt,
   docbook_xml_dtd_45,
@@ -39,8 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
     libxml2.bin
     docbook5
-    python3Packages.pytest
-    python3Packages.pytest-timeout
+    python313Packages.pytest
+    python313Packages.pytest-timeout
     systemd
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
