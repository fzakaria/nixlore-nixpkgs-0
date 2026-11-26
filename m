From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gss: enable strictDeps
Date: Thu, 26 Nov 2026 09:51:06 +0000
Message-ID: <593524.patch.36780d5c167c@nixpkgs.nixlore.dev>
In-Reply-To: <593524@nixpkgs.nixlore.dev>
References: <593524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593524/commits/36780d5c167c7cc845140e60fddbd387dd4883ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gss/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gss/package.nix b/pkgs/by-name/gs/gss/package.nix
index 86417ff8ac97..679508da5888 100644
--- a/pkgs/by-name/gs/gss/package.nix
+++ b/pkgs/by-name/gs/gss/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optional withShishi shishi;
 
+  strictDeps = true;
+
   preConfigure = ''
     patchShebangs doc/gdoc
     ./autogen.sh
