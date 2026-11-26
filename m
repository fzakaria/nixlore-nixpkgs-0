From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soxr: enable strictDeps
Date: Thu, 26 Nov 2026 17:31:19 +0000
Message-ID: <593734.patch.180cb6a84f60@nixpkgs.nixlore.dev>
In-Reply-To: <593734@nixpkgs.nixlore.dev>
References: <593734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593734/commits/180cb6a84f601b658e92a39e8883b467ee20176a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soxr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/soxr/package.nix b/pkgs/by-name/so/soxr/package.nix
index d53700e391c2..af2f6e9fc32f 100644
--- a/pkgs/by-name/so/soxr/package.nix
+++ b/pkgs/by-name/so/soxr/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     # Workaround for upstream not using GNUInstallDirs.
     "-DINCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
