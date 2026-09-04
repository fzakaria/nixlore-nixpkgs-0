From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] noctalia: pin libqalculate 5.12.0
Date: Fri, 04 Sep 2026 15:40:04 +0000
Message-ID: <559940.patch.153ed294af91@nixpkgs.nixlore.dev>
In-Reply-To: <559940@nixpkgs.nixlore.dev>
References: <559940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559940/commits/153ed294af91eed7ea8c70fdfcc97fed83bbce7d
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: stable-only pin, master already builds against libqalculate 5.12.0
---
 pkgs/by-name/no/noctalia/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 3489cb046358..a11c7f1cbcf9 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -62,6 +62,16 @@ let
       hash = "sha256-BlyXJtAI7WqXCTT3ylww8zoG0hBxaojJnQDvdQOXJPE=";
     };
   };
+  # libqalculate 5.10.0 makes noctalia segfault, 5.12.0 works
+  libqalculate' = libqalculate.overrideAttrs {
+    version = "5.12.0";
+    src = fetchFromGitHub {
+      owner = "qalculate";
+      repo = "libqalculate";
+      tag = "v5.12.0";
+      hash = "sha256-f9FzFcu2LtBM6B6apYo7uobeR5uZVb02FxX7Kng/rRI=";
+    };
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
@@ -99,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libical
     libjxl
-    libqalculate
+    libqalculate'
     librsvg
     libsecret
     libsndfile
