From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendune: fix build
Date: Fri, 17 Apr 2026 21:57:34 +0000
Message-ID: <511024.patch.bb444edc147d@nixpkgs.nixlore.dev>
In-Reply-To: <511024@nixpkgs.nixlore.dev>
References: <511024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511024/commits/bb444edc147dd2402ad111547c7d6b4aa8a954b7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendune/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opendune/package.nix b/pkgs/by-name/op/opendune/package.nix
index e8fc1d01859a..ff8b22cfaef7 100644
--- a/pkgs/by-name/op/opendune/package.nix
+++ b/pkgs/by-name/op/opendune/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "15rvrnszdy3db8s0dmb696l4isb3x2cpj7wcl4j09pdi59pc8p37";
   };
 
+  postPatch = ''
+    substituteInPlace include/types.h \
+      --replace-fail "typedef unsigned char bool;" ""
+  '';
+
   configureFlags = [
     "--with-alsa=${lib.getLib alsa-lib}/lib/libasound.so"
     "--with-pulse=${lib.getLib libpulseaudio}/lib/libpulse.so"
