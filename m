From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mantohtml: init at 2.0.1
Date: Mon, 15 Dec 2025 08:14:33 +0000
Message-ID: <470953.patch.3736f560eb90@nixpkgs.nixlore.dev>
In-Reply-To: <470953@nixpkgs.nixlore.dev>
References: <470953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470953/commits/3736f560eb9043049063f33ffad035abfcedade6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ma/mantohtml/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ma/mantohtml/package.nix

diff --git a/pkgs/by-name/ma/mantohtml/package.nix b/pkgs/by-name/ma/mantohtml/package.nix
new file mode 100644
index 000000000000..f6ad311d60b5
--- /dev/null
+++ b/pkgs/by-name/ma/mantohtml/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mantohtml";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = "mantohtml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1hNKNCAYTYAAHIdodr5b8tqd8RFB2a5Ug78XeNj08Xc=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'prefix	=	$(DESTDIR)/usr/local' 'prefix=$(DESTDIR)'
+  '';
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  meta = {
+    description = "Man page to HTML converter";
+    homepage = "https://github.com/michaelrsweet/mantohtml";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+  };
+})
