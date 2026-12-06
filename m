From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fltk_1_3: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:09:45 +0000
Message-ID: <598341.patch.31b281111a8c@nixpkgs.nixlore.dev>
In-Reply-To: <598341@nixpkgs.nixlore.dev>
References: <598341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598341/commits/31b281111a8cc6f57bd90948ac70e9971bdaaad4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fltk_1_3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index 70769d55ea20..b4787697736a 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'set (FLTK_CONFIG_PATH FLTK.framework/Resources/CMake)' 'set (FLTK_CONFIG_PATH ''${FLTK_DATADIR}/fltk)'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -182,6 +185,8 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     substituteInPlace $out/bin/fltk-config \
       --replace-fail "/$out/" "/"
+    # fltk-config runs on the build platform
+    patchShebangs --build $out/bin/fltk-config
   '';
 
   passthru.updateScript = nix-update-script {
