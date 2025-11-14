From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swt: Disable -Werror during build
Date: Fri, 14 Nov 2025 17:30:10 +0000
Message-ID: <461645.patch.e76d1539d77d@nixpkgs.nixlore.dev>
In-Reply-To: <461645@nixpkgs.nixlore.dev>
References: <461645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461645/commits/e76d1539d77d6e890e5f714bb0cfce54d148cc75
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `swt` package was using deprecated functions from gtk-pixbuf, causing
warnings. Additionally, they had `-Werror` enabled in their build, turning
this into a build failure. This commit removes `-Werror`, letting the
package build.
---
 pkgs/by-name/sw/swt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index da7139ae86b1..6c94ca6ed33f 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -77,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
   # GTK4 is not supported yet. See:
   # https://github.com/eclipse-platform/eclipse.platform.swt/issues/652
   makeFlags = "gtk3";
+
+  postPatch = "sed -i '/^CFLAGS += -Werror$/d' library/make_linux.mak";
+
   preBuild = ''
     cd library
     mkdir -p ${finalAttrs.OUTPUT_DIR}
