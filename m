From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: backport vix pointer argument handling
Date: Wed, 09 Dec 2026 19:10:28 +0000
Message-ID: <599984.patch.8a0a848ab514@nixpkgs.nixlore.dev>
In-Reply-To: <599984@nixpkgs.nixlore.dev>
References: <599984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599984/commits/8a0a848ab5144edf04581233da6c39612c95185c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.9
---
 pkgs/by-name/pl/pleroma/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index adade4f84d7d..33528cb3771f 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -98,6 +98,13 @@ beamPackages.mixRelease rec {
           glib.dev
         ];
         env.VIX_COMPILATION_MODE = "PLATFORM_PROVIDED_LIBVIPS";
+        # libvips 8.19 exposes raw C callback arguments; Vix already skips
+        # unsupported optional types once their metadata can be read.
+        postPatch = ''
+          substituteInPlace c_src/g_object/g_param_spec.c \
+            --replace-fail 'G_IS_PARAM_SPEC_OBJECT(pspec)) {' \
+                           'G_IS_PARAM_SPEC_OBJECT(pspec) || G_IS_PARAM_SPEC_POINTER(pspec)) {'
+        '';
       };
 
       # This needs a different version (1.0.14 -> 1.0.18) to build properly with
