From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger: fix build with cmake 4
Date: Wed, 08 Oct 2025 13:35:15 +0000
Message-ID: <449930.patch.3c4403956918@nixpkgs.nixlore.dev>
In-Reply-To: <449930@nixpkgs.nixlore.dev>
References: <449930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449930/commits/3c44039569180cce5bb339153d052752aac7246e
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/ledger/package.nix b/pkgs/by-name/le/ledger/package.nix
index 83968f43d1bd..5f218e1a7bec 100644
--- a/pkgs/by-name/le/ledger/package.nix
+++ b/pkgs/by-name/le/ledger/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_DOCS:BOOL=ON"
     "-DUSE_PYTHON:BOOL=${if usePython then "ON" else "OFF"}"
     "-DUSE_GPGME:BOOL=${if gpgmeSupport then "ON" else "OFF"}"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   # by default, it will query the python interpreter for it's sitepackages location
