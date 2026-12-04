From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:25:14 +0000
Message-ID: <597410.patch.fed9eac48b88@nixpkgs.nixlore.dev>
In-Reply-To: <597410@nixpkgs.nixlore.dev>
References: <597410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597410/commits/fed9eac48b885947e0c16a6952c201baeadafe09
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index de6251fba249..0c892214d681 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -43,10 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     unzip
-  ];
+  ]
+  ++ lib.optional enablePython python3Packages.python;
 
   buildInputs = [
     boost
