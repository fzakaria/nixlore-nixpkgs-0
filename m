From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] c-blosc: fix build with gcc 15 on aarch64-linux
Date: Fri, 26 Dec 2025 17:00:51 +0000
Message-ID: <474382.patch.22d8ba18610a@nixpkgs.nixlore.dev>
In-Reply-To: <474382@nixpkgs.nixlore.dev>
References: <474382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474382/commits/22d8ba18610aa5343956ca081e155ce2232c6356
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/c-blosc/1.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/c-blosc/1.nix b/pkgs/development/libraries/c-blosc/1.nix
index 26192b5493c2..a84969e2a80b 100644
--- a/pkgs/development/libraries/c-blosc/1.nix
+++ b/pkgs/development/libraries/c-blosc/1.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/Blosc/c-blosc/commit/051b9d2cb9437e375dead8574f66d80ebce47bee.patch?full_index=1";
       hash = "sha256-90dUd8KQqq+uVbngfoKF45rmFxbLVVgZjg0Xfc/vpcc=";
     })
+    # backport patch for gcc 15 compatibility
+    (fetchpatch {
+      url = "https://github.com/Blosc/c-blosc/commit/774f6a0ebaa0c617f7f13ccf6bc89d17eba04654.patch?full_index=1";
+      hash = "sha256-C5nwMXjmlxkBvN1/4fuGTgFANqTD/+ikxYPLo1fwm6Q=";
+    })
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
