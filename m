From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unittest-cpp: fix build with CMake 4
Date: Wed, 17 Sep 2025 01:02:02 +0000
Message-ID: <443621.patch.a5d807477856@nixpkgs.nixlore.dev>
In-Reply-To: <443621@nixpkgs.nixlore.dev>
References: <443621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443621/commits/a5d807477856862b37087833fb3728a881fc9112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/un/unittest-cpp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/un/unittest-cpp/package.nix b/pkgs/by-name/un/unittest-cpp/package.nix
index 58f859ae43ea..8ddbc575fbe5 100644
--- a/pkgs/by-name/un/unittest-cpp/package.nix
+++ b/pkgs/by-name/un/unittest-cpp/package.nix
@@ -25,6 +25,14 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Fix the build with CMake 4.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 2.8.1)' \
+        'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   # Fix 'Version:' setting in .pc file. TODO: remove once upstreamed:
   #     https://github.com/unittest-cpp/unittest-cpp/pull/188
   cmakeFlags = [ "-DPACKAGE_VERSION=${version}" ];
