From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wxwidgets_3_2: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:09:43 +0000
Message-ID: <598341.patch.8e040bbcbb4f@nixpkgs.nixlore.dev>
In-Reply-To: <598341@nixpkgs.nixlore.dev>
References: <598341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598341/commits/8e040bbcbb4f6ce7a8106f7884f75e956f2d3d4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxwidgets_3_2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wx/wxwidgets_3_2/package.nix b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
index f2dc04d136ba..dfeabc123d56 100644
--- a/pkgs/by-name/wx/wxwidgets_3_2/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vBxFhzM0ZYV8KIEahhLVdOIRTohj9itG8iyLDAn6/NU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -138,6 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
     inherit compat28 compat30 unicode;
   };
 
+  # wx-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/lib/wx/config
+  '';
+
   meta = {
     homepage = "https://www.wxwidgets.org/";
     description = "Cross-Platform C++ GUI Library";
