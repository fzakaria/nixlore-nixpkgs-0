From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merkaartor: fix build
Date: Fri, 30 Oct 2026 19:15:00 +0000
Message-ID: <581090.patch.d32efb42db42@nixpkgs.nixlore.dev>
In-Reply-To: <581090@nixpkgs.nixlore.dev>
References: <581090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581090/commits/d32efb42db42c1802a9f5800760249794648a17c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merkaartor/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
index c582cfe961d1..2e8562f0bb99 100644
--- a/pkgs/by-name/me/merkaartor/package.nix
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -40,6 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # protobuf's headers pull in abseil, and the abseil in nixpkgs is built as
+  # C++20: its installed headers use std::partial_ordering and friends, which
+  # fails to compile when the consumer uses C++17.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "set(CMAKE_CXX_STANDARD 17)" "set(CMAKE_CXX_STANDARD 20)"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
