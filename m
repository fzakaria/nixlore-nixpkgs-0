From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: don't treat warning as errors
Date: Wed, 05 Nov 2025 19:17:24 +0000
Message-ID: <458906.patch.2ac6240d36cc@nixpkgs.nixlore.dev>
In-Reply-To: <458906@nixpkgs.nixlore.dev>
References: <458906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458906/commits/2ac6240d36cc51472f2aa0792f508db8bb5c6096
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://hydra.nixos.org/build/310775158/

ZHF: #457852

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/wa/warzone2100/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 3b5f437983cd..6a30c62856ba 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
                       --replace '"which "' '"${which}/bin/which "'
     substituteInPlace lib/exceptionhandler/exceptionhandler.cpp \
                       --replace "which %s" "${which}/bin/which %s"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CONFIGURE_WZ_COMPILER_WARNINGS()" ""
   '';
 
   cmakeFlags = [
