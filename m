From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] v4l-utils: enable strictDeps
Date: Thu, 26 Nov 2026 10:31:07 +0000
Message-ID: <593542.patch.eb43c9e2d189@nixpkgs.nixlore.dev>
In-Reply-To: <593542@nixpkgs.nixlore.dev>
References: <593542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593542/commits/eb43c9e2d189a2b48b3e928146a400b180a76102
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l-utils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
index 774c4be3784b..a258416edaeb 100644
--- a/pkgs/by-name/v4/v4l-utils/package.nix
+++ b/pkgs/by-name/v4/v4l-utils/package.nix
@@ -11,6 +11,7 @@
   perl,
   argp-standalone,
   libjpeg,
+  gettext,
   json_c,
   libbpf,
   libelf,
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     doxygen
+    gettext
     meson
     ninja
     pkg-config
@@ -106,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ libjpeg ];
 
+  strictDeps = true;
+
   postPatch = ''
     patchShebangs utils/
   '';
