From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wxwidgets_3_3: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:09:44 +0000
Message-ID: <598341.patch.78a73ab3817b@nixpkgs.nixlore.dev>
In-Reply-To: <598341@nixpkgs.nixlore.dev>
References: <598341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598341/commits/78a73ab3817b11f1f6346dcb0ee6afff31743977
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxwidgets_3_3/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 76464fbd982b..24ac15d4bde7 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J04XE/62Ih+ZnYkl3cMEAAKRnFhPmOynMbZUbozk/gY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -127,6 +130,11 @@ stdenv.mkDerivation (finalAttrs: {
       ;
   };
 
+  # wx-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/lib/wx/config
+  '';
+
   meta = {
     homepage = "https://www.wxwidgets.org/";
     description = "Cross-Platform C++ GUI Library";
