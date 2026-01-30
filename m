From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] swt: move NIX_CFLAGS_COMPILE and others into env for structuredAttrs
Date: Fri, 30 Jan 2026 22:11:33 +0000
Message-ID: <485484.patch.3c36e9732a1c@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484/commits/3c36e9732a1cb87c6ece430c5a81e4831101be68
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swt/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index b08b779814ff..db2f8ad1b41d 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -76,19 +76,24 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
-  SWT_JAVA_HOME = jdk;
-  AWT_LIB_PATH = "${jdk}/lib/openjdk/lib";
-  # Used by the makefile which is responsible for the shared objects only
-  OUTPUT_DIR = "${placeholder "out"}/lib";
   # GTK4 is not supported yet. See:
   # https://github.com/eclipse-platform/eclipse.platform.swt/issues/652
   makeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "gtk3" ];
 
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-std=gnu17";
+  env = {
+    SWT_JAVA_HOME = jdk;
+    AWT_LIB_PATH = "${jdk}/lib/openjdk/lib";
+    # Used by the makefile which is responsible for the shared objects only
+    OUTPUT_DIR = "${placeholder "out"}/lib";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux "substituteInPlace library/make_linux.mak --replace-fail 'CFLAGS += -Werror' ''";
   preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
     cd library
-    mkdir -p ${finalAttrs.OUTPUT_DIR}
+    mkdir -p $OUTPUT_DIR
   '';
 
   # Build the jar (Linux only, Darwin uses prebuilt)
