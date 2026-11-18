From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libksba: enable strictDeps
Date: Wed, 18 Nov 2026 14:22:46 +0000
Message-ID: <589935.patch.ba658dd0a965@nixpkgs.nixlore.dev>
In-Reply-To: <589935@nixpkgs.nixlore.dev>
References: <589935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589935/commits/ba658dd0a965e7fc45fa994c2f33a19afd1a1da3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libksba/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libksba/package.nix b/pkgs/by-name/li/libksba/package.nix
index c38595e7441d..dd074f81bcb8 100644
--- a/pkgs/by-name/li/libksba/package.nix
+++ b/pkgs/by-name/li/libksba/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ libgpg-error ];
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+
   hardeningDisable = [ "strictflexarrays3" ];
 
   configureFlags = [ "--with-libgpg-error-prefix=${libgpg-error.dev}" ];
