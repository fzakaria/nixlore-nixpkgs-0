From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gst-thumbnailers: enable `strictDeps` and `__structuredAttrs`
Date: Wed, 25 Mar 2026 21:21:51 +0000
Message-ID: <503509.patch.468c14958186@nixpkgs.nixlore.dev>
In-Reply-To: <503509@nixpkgs.nixlore.dev>
References: <503509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503509/commits/468c14958186e22f3988336e8f90fae350962ed7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 142919df8ee4d4c86008982e64e5c503891faeb5)
---
 pkgs/by-name/gs/gst-thumbnailers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
index 3b84499f8a7c..61f8d397b1ae 100644
--- a/pkgs/by-name/gs/gst-thumbnailers/package.nix
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
