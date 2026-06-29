From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] isa-l: mark unbroken for aarch64-darwin
Date: Mon, 29 Jun 2026 13:20:29 +0000
Message-ID: <536654.patch.b71417e791dc@nixpkgs.nixlore.dev>
In-Reply-To: <536654@nixpkgs.nixlore.dev>
References: <536654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536654/commits/b71417e791dcf9d48a42a3c052fe572a4f420c9f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a gzip encoded test file and works without errors.
---
 pkgs/by-name/is/isa-l/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index 22bdfce4ef02..ae3af26a13b4 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -97,9 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = lib.platforms.all;
     badPlatforms = [
-      # <instantiation>:4:26: error: unexpected token in argument list
-      #  movk x7, p4_low_b1, lsl 16
-      "aarch64-darwin"
       # https://github.com/intel/isa-l/issues/188
       "i686-linux"
     ];
