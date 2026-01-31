From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xf86-input-wacom: supply version for configure
Date: Sat, 31 Jan 2026 10:13:40 +0000
Message-ID: <485588.patch.c4d84aa909dd@nixpkgs.nixlore.dev>
In-Reply-To: <485588@nixpkgs.nixlore.dev>
References: <485588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485588/commits/c4d84aa909dd2e2b73596499b526a13bee56802d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-input-wacom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index 3d50772f89dc..d0d57d1fdcc6 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-12m9PL28NnqIwNpGHOFqjJaNrzBaagdG3Sp/jSLpgkE=";
   };
 
+  preConfigure = ''
+    # See VERFILE in git-version-gen
+    echo ${finalAttrs.version} > version
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
