From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] mecab: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:13:02 +0000
Message-ID: <598343.patch.1d750bb64cdf@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/1d750bb64cdff8c28367e3b89ba1fc556dd587d1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mecab/base.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mecab/base.nix b/pkgs/by-name/me/mecab/base.nix
index e4270d04ceb6..13c1817c8680 100644
--- a/pkgs/by-name/me/mecab/base.nix
+++ b/pkgs/by-name/me/mecab/base.nix
@@ -11,6 +11,9 @@ finalAttrs: {
     rootDir = "mecab";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ libiconv ];
 
   configureFlags = [
@@ -22,4 +25,9 @@ finalAttrs: {
   makeFlags = [ "CXXFLAGS=-std=c++14" ];
 
   doCheck = true;
+
+  # mecab-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/mecab-config
+  '';
 }
