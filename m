From: "Michi" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger: fix build against CMake >= 3.10
Date: Tue, 07 Oct 2025 23:31:02 +0000
Message-ID: <449708.patch.5330151582ec@nixpkgs.nixlore.dev>
In-Reply-To: <449708@nixpkgs.nixlore.dev>
References: <449708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449708/commits/5330151582ec04fc35df6a0ff484063d48d64241
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/ledger/package.nix b/pkgs/by-name/le/ledger/package.nix
index 83968f43d1bd..fafa2d74148c 100644
--- a/pkgs/by-name/le/ledger/package.nix
+++ b/pkgs/by-name/le/ledger/package.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation rec {
     "-DBUILD_DOCS:BOOL=ON"
     "-DUSE_PYTHON:BOOL=${if usePython then "ON" else "OFF"}"
     "-DUSE_GPGME:BOOL=${if gpgmeSupport then "ON" else "OFF"}"
+    # See https://github.com/NixOS/nixpkgs/issues/445447
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   # by default, it will query the python interpreter for it's sitepackages location
