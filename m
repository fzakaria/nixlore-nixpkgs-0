From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u2ps: fix build with gcc 15
Date: Tue, 12 May 2026 22:44:38 +0000
Message-ID: <519570.patch.7f963f1dd4ea@nixpkgs.nixlore.dev>
In-Reply-To: <519570@nixpkgs.nixlore.dev>
References: <519570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519570/commits/7f963f1dd4ead27e6dd2fa3911fb4debd60febf2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u2/u2ps/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/u2/u2ps/package.nix b/pkgs/by-name/u2/u2ps/package.nix
index fbf8111d7b90..d92efd1b34fe 100644
--- a/pkgs/by-name/u2/u2ps/package.nix
+++ b/pkgs/by-name/u2/u2ps/package.nix
@@ -16,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sa0CL47PwYVDykxzF8KeWhz7HXAX6jZ0AcfecD+aFyg=";
   };
 
+  postPatch = ''
+    # Fix for newer C standards
+    substituteInPlace u2ps.h \
+      --replace-fail "typedef unsigned char bool;" "#include <stdbool.h>"
+  '';
+
   buildInputs = [ ghostscript_headless ];
 
   # gcc 15 defaults to C23 where bool is a keyword; u2ps does `typedef unsigned char bool;`
