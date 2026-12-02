From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.brax: fix mujoco 4.1.0 compatibility
Date: Wed, 02 Dec 2026 19:39:32 +0000
Message-ID: <596775.patch.8842b635267b@nixpkgs.nixlore.dev>
In-Reply-To: <596775@nixpkgs.nixlore.dev>
References: <596775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596775/commits/8842b635267b8f2743e76e1a0474dcbe82b5be5a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brax/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index 9cec2db7179c..0c2cc3f8df35 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -51,6 +52,15 @@ buildPythonPackage (finalAttrs: {
     # AttributeError: jax.device_put_replicated is deprecated; use jax.device_put instead.
     # See https://docs.jax.dev/en/latest/migrate_pmap.html#drop-in-replacements for a drop-in replacement.
     ./dont-use-device_put_replicated-compat.patch
+
+    # Fix compatibility with mujoco >= 4.1.0, which removed `geom_solmix`
+    # Merged upstream (no associated PR), not in a release yet
+    # https://github.com/google/brax/commit/0edcab0d58b4551875e78b33d81ecb52b09ef8ef
+    (fetchpatch {
+      name = "remove-solmix.patch";
+      url = "https://github.com/google/brax/commit/0edcab0d58b4551875e78b33d81ecb52b09ef8ef.patch";
+      hash = "sha256-KPP93Qf364f6RfLxtfWUHGaR6O43wedP130HIuKLXNQ=";
+    })
   ];
 
   postPatch =
