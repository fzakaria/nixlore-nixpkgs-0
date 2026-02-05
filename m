From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] gams: use strictDeps and structuredAttrs
Date: Thu, 05 Feb 2026 16:51:31 +0000
Message-ID: <487343.patch.4968bfbab51d@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/4968bfbab51d7a34b762920b8a76137000936052
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 5e57d580f833..01385fdc5d7f 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${finalAttrs.version}/linux/linux_x64_64_sfx.exe";
     hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
   };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   unpackCmd = "unzip $src";
   nativeBuildInputs = [ unzip ];
   buildInputs = [ file ];
