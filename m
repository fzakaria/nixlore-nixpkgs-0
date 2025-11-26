From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-local-agent: fix wheel build script for all architectures
Date: Wed, 26 Nov 2025 21:00:40 +0000
Message-ID: <465370.patch.2dcdcf9974e7@nixpkgs.nixlore.dev>
In-Reply-To: <465370@nixpkgs.nixlore.dev>
References: <465370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465370/commits/2dcdcf9974e7b3d171d4a2af3d4dbea3d078d3f1
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream builds hardcoddes the wheel package build to x86-64.
This commit patches that script to take into consideration the build architecture.
---
 .../python-modules/proton-vpn-local-agent/default.nix     | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
index 373fcdd04a91..8fcc2f597627 100644
--- a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
@@ -47,6 +47,14 @@ buildPythonPackage rec {
     rustPlatform.cargoCheckHook
   ];
 
+  postPatch = ''
+    substituteInPlace scripts/build_wheel.py \
+      --replace-fail 'ARCH = "x86_64"' \
+                     'ARCH = "${stdenv.hostPlatform.uname.processor}"' \
+      --replace-fail 'LIB_PATH = get_lib_path("x86_64-unknown-linux-gnu")' \
+                     'LIB_PATH = get_lib_path("${stdenv.hostPlatform.config}")'
+  '';
+
   postBuild = ''
     ${python.interpreter} scripts/build_wheel.py
     mkdir -p ./dist
