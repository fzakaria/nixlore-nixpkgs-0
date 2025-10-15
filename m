From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] refined commit
Date: Wed, 15 Oct 2025 13:18:56 +0000
Message-ID: <452256.patch.a3613f2dbaf0@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/a3613f2dbaf09483381f7eec6fa20086a79f7e16
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
index 5a25a1aaddf5..71ea016e62ff 100644
--- a/pkgs/by-name/sg/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -15,8 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkgs.pkg-config ];
   buildInputs = [ pkgs.gtk3 ];
 
-  buildPhase = ''
+  preBuild = ''
     cd src
+  '';
+
+  buildPhase = ''
     ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
   '';
   installPhase = ''
