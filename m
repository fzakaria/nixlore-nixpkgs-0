From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] d-seams: enable on darwin
Date: Fri, 16 Oct 2026 04:56:36 +0000
Message-ID: <574701.patch.1a17eee69d95@nixpkgs.nixlore.dev>
In-Reply-To: <574701@nixpkgs.nixlore.dev>
References: <574701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574701/commits/1a17eee69d95aa94b222edd1a28981145f53c49a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's meson.build adds -D_LIBCPP_DISABLE_AVAILABILITY on macOS
for conda, which ships a newer libc++. Against the system libc++ that
makes libyodaLib reference std::__hash_memory, which it doesn't
export, so every test failed to load. Drop the flag.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/d-/d-seams/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
index 1ff233e5c662..fb62d88736de 100644
--- a/pkgs/by-name/d-/d-seams/package.nix
+++ b/pkgs/by-name/d-/d-seams/package.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9tLjz+HrdJN0Ok1ByH/URGDnfFMCxtDec0bsQpb1EC4=";
   };
 
+  # Upstream disables libc++ availability checks for conda's newer libc++.
+  # We link the system libc++, so the checks must stay on.
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "_args += ['-D_LIBCPP_DISABLE_AVAILABILITY']" ""
+  '';
+
   doCheck = true;
   strictDeps = true;
   __structuredAttrs = true;
@@ -55,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://dseams.info";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iedame ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "seams";
   };
 })
