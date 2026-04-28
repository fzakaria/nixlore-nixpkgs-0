From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ueransim: backport `gcc-15` fix
Date: Tue, 28 Apr 2026 15:01:42 +0000
Message-ID: <514438.patch.82ae2f551cab@nixpkgs.nixlore.dev>
In-Reply-To: <514438@nixpkgs.nixlore.dev>
References: <514438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514438/commits/82ae2f551cab1aa04dbd06da222b44a29d5b9abf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/320137255:

    /build/source/src/ext/yaml-cpp/emitterutils.cpp:221:11: error: 'uint16_t' was not declared in this scope
      221 | std::pair<uint16_t, uint16_t> EncodeUTF16SurrogatePair(int codePoint) {
          |           ^~~~~~~~

(cherry picked from commit 0eadfd334f4f6b3f540db3db17e260644fd5ac9c)
---
 pkgs/by-name/ue/ueransim/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
index deee199ecad7..d57896a7c0f8 100644
--- a/pkgs/by-name/ue/ueransim/package.nix
+++ b/pkgs/by-name/ue/ueransim/package.nix
@@ -4,6 +4,7 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
+  fetchpatch,
   lksctp-tools,
   iproute2,
   unstableGitUpdater,
@@ -20,6 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8OxJzEcpFT6e/nQw1VK9kBdw9ulXedCpUEaBxIAN9cA=";
   };
 
+  patches = [
+    # Fix gcc-15 build failure:
+    #   https://github.com/aligungr/UERANSIM/pull/777
+    (fetchpatch {
+      name = "gcc-15.patch";
+      url = "https://github.com/aligungr/UERANSIM/commit/8ffce535a11b63f688552c5c81f7d3ac793f47de.patch";
+      hash = "sha256-w2T7PTR/ELNf9sre/GoHqZQb9A8k54cTKoce/RZ7XCU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
