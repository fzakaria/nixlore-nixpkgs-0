From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: use apriltag from nixpkgs in apriltag-sys
Date: Wed, 20 May 2026 08:20:33 +0000
Message-ID: <522177.patch.8d88c746f607@nixpkgs.nixlore.dev>
In-Reply-To: <522177@nixpkgs.nixlore.dev>
References: <522177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522177/commits/8d88c746f607c8f0cdb88ae02daa4aab6afb826d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c28fe180c3e2..02b75045bf8b 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   alsa-lib,
+  apriltag,
   atk,
   autoconf,
   automake,
@@ -53,6 +54,12 @@
     buildInputs = [ alsa-lib ];
   };
 
+  apriltag-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ apriltag ];
+    env.APRILTAG_SYS_METHOD = "pkg-config";
+  };
+
   # Force using the cmake backend. At least on Darwin, the build else gets confused and fails.
   aws-lc-sys = prev: {
     nativeBuildInputs = [ cmake ];
