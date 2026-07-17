From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: fix build on Darwin
Date: Fri, 17 Jul 2026 03:17:23 +0000
Message-ID: <542800.patch.10f958d74f64@nixpkgs.nixlore.dev>
In-Reply-To: <542800@nixpkgs.nixlore.dev>
References: <542800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542800/commits/10f958d74f64f0048901106f1c882a0b70522a32
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround for https://github.com/NixOS/nixpkgs/pull/536365
---
 pkgs/by-name/si/sioyek/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 1b2436bb4e7c..b3bf5687c79a 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -8,6 +8,7 @@
   gumbo,
   harfbuzz,
   jbig2dec,
+  llvmPackages,
   mujs,
   mupdf,
   openjpeg,
@@ -42,10 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
     qt6.qmake
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.lld ];
 
   qmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "CONFIG+=non_portable" ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Work around ld64's libc++ hardening issue.
+    # TODO: Remove once #536365 reaches this branch.
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   postPatch = ''
     substituteInPlace pdf_viewer_build_config.pro \
       --replace-fail "-lmupdf-threads" "-lgumbo -lharfbuzz -lfreetype -ljbig2dec -ljpeg -lopenjp2" \
