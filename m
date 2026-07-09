From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ace-of-penguins: fix help triggering segfault
Date: Thu, 09 Jul 2026 16:37:54 +0000
Message-ID: <540049.patch.cc9349a4bb41@nixpkgs.nixlore.dev>
In-Reply-To: <540049@nixpkgs.nixlore.dev>
References: <540049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540049/commits/cc9349a4bb416269f1b93034955a6ab4a6eb56a0
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ace-of-penguins/fix-wayland-segfault.patch   | 16 ++++++++++++++++
 pkgs/by-name/ac/ace-of-penguins/package.nix      |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ac/ace-of-penguins/fix-wayland-segfault.patch

diff --git a/pkgs/by-name/ac/ace-of-penguins/fix-wayland-segfault.patch b/pkgs/by-name/ac/ace-of-penguins/fix-wayland-segfault.patch
new file mode 100644
index 000000000000..0e2d0a63aee8
--- /dev/null
+++ b/pkgs/by-name/ac/ace-of-penguins/fix-wayland-segfault.patch
@@ -0,0 +1,16 @@
+diff --git a/lib/help.c b/lib/help.c
+--- a/lib/help.c
++++ b/lib/help.c
+@@ -177,8 +177,12 @@
+   for (i=0; i<17; i++)
+   {
+     if (!fonts[i])
+       fonts[i] = XLoadQueryFont(display, i & STYLE_TT ? "fixed" : "variable");
++    if (!fonts[i])
++      fonts[i] = XLoadQueryFont(display, "fixed");
++    if (!fonts[i])
++      return;
+     thin_space[i] = XTextWidth(fonts[i], " ", 1);
+   }
+   for (i=0; i<NTAGS; i++)
+     tags[i].taglen = strlen(tags[i].tag);
\ No newline at end of file
diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index 5ca4ce5b5227..a7c39735e09f 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-gcc-14.patch
     # error: initialization of 'void (*)(int,  int,  int)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
     ./fix-gcc-15.patch
+    # fixes Wayland segfault from missing X11 fonts by providing a fallback
+    ./fix-wayland-segfault.patch
   ];
 
   nativeBuildInputs = [
