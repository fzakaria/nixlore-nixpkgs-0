From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vips: install bash completion
Date: Sun, 29 Nov 2026 16:23:50 +0000
Message-ID: <595108.patch.2d630b85503c@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/2d630b85503cec8273e9a5c7f10b7f3d020a71eb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 3c2b2198abea..12b8ab509956 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -7,6 +7,7 @@
   docbook-xsl-nons,
   gi-docgen,
   gobject-introspection,
+  installShellFiles,
   meson,
   ninja,
   pkg-config,
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook-xsl-nons
+    installShellFiles
     meson
     ninja
     pkg-config
@@ -149,6 +151,10 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ bc ];
 
+  postInstall = ''
+    installShellCompletion --bash --name vips ../completions/vips-completion.bash
+  '';
+
   postFixup = ''
     moveToOutput "share/doc" "$devdoc"
   '';
