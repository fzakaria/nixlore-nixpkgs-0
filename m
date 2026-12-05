From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtmpdump: enable structuredAttrs
Date: Sat, 05 Dec 2026 13:50:58 +0000
Message-ID: <597936.patch.87aab832831a@nixpkgs.nixlore.dev>
In-Reply-To: <597936@nixpkgs.nixlore.dev>
References: <597936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597936/commits/87aab832831abdc58cb0186dd19164a6e08ded61
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtmpdump/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index a5610d990b43..543c4f9749ab 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -37,12 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  preBuild = ''
-    makeFlagsArray+=(CC="$CC")
-  '';
-
   makeFlags = [
     "prefix=$(out)"
+    "CC:=$(CC)"
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ]
   ++ lib.optional gnutlsSupport "CRYPTO=GNUTLS"
@@ -84,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheck = true;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Toolkit for RTMP streams";
     homepage = "https://rtmpdump.mplayerhq.hu/";
