From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nco: move env variable into env
Date: Tue, 20 Oct 2026 09:47:44 +0000
Message-ID: <576315.patch.7155ca30beec@nixpkgs.nixlore.dev>
In-Reply-To: <576315@nixpkgs.nixlore.dev>
References: <576315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576315/commits/7155ca30beecd5c7b69f11fa229ecd3ec3d79067
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nco/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/nco/package.nix b/pkgs/by-name/nc/nco/package.nix
index 76d687bfb766..f882bb2bebc9 100644
--- a/pkgs/by-name/nc/nco/package.nix
+++ b/pkgs/by-name/nc/nco/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # fixes libm.so.6: error adding symbols: DSO missing from command line
-  NIX_LDFLAGS = "-lm";
+  env.NIX_LDFLAGS = "-lm";
 
   makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "LIBTOOL=${libtool}/bin/libtool" ];
 
