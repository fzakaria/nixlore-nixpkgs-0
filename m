From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renameutils: fix build with gcc 15
Date: Fri, 02 Jan 2026 16:19:44 +0000
Message-ID: <476273.patch.6a44c3361c68@nixpkgs.nixlore.dev>
In-Reply-To: <476273@nixpkgs.nixlore.dev>
References: <476273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476273/commits/6a44c3361c681ce1376f22e39dd8909c0666ce7f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renameutils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/renameutils/package.nix b/pkgs/by-name/re/renameutils/package.nix
index 77180071f168..8dfafc645538 100644
--- a/pkgs/by-name/re/renameutils/package.nix
+++ b/pkgs/by-name/re/renameutils/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
       --replace "ls_program = xstrdup(\"ls\")" "ls_program = xstrdup(\"${coreutils}/bin/ls\")"
   '';
 
+  # Fix build with gcc 15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeBuildInputs = [ readline ];
 
   preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
