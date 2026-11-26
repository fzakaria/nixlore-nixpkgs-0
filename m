From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth: resolve DocBook DTD offline and check version substitution
Date: Thu, 26 Nov 2026 12:47:34 +0000
Message-ID: <593601.patch.b6a50a93ef93@nixpkgs.nixlore.dev>
In-Reply-To: <593601@nixpkgs.nixlore.dev>
References: <593601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593601/commits/b6a50a93ef931287788f28300536a4813097d9a2
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/pl/plymouth/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plymouth/package.nix b/pkgs/by-name/pl/plymouth/package.nix
index 03386071bf0c..bff0450a07bc 100644
--- a/pkgs/by-name/pl/plymouth/package.nix
+++ b/pkgs/by-name/pl/plymouth/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   ninja,
   docbook-xsl-nons,
+  docbook_xml_dtd_42,
   gettext,
   libxslt,
   gtk3,
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     ninja
     docbook-xsl-nons
+    docbook_xml_dtd_42
     gettext
     libxslt
   ];
@@ -104,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build \
-      --replace "run_command(['scripts/generate-version.sh'], check: true).stdout().strip()" "'${finalAttrs.version}'"
+      --replace-fail "run_command(['scripts/generate-version.sh'], check: true).stdout().strip()" "'${finalAttrs.version}'"
 
     # prevent installing unused non-$out dirs to DESTDIR
     sed -i '/^install_emptydir/d' src/meson.build
