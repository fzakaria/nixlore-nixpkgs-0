From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x3270: 4.4ga6 -> 4.5ga5
Date: Fri, 22 May 2026 13:47:38 +0000
Message-ID: <523045.patch.ed275db6eaa5@nixpkgs.nixlore.dev>
In-Reply-To: <523045@nixpkgs.nixlore.dev>
References: <523045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523045/commits/ed275db6eaa588fa0a10e40b4c095717001947ad
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/x3/x3270/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index e474ddc2f15c..50d615ded7ab 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -24,8 +24,8 @@
 }:
 let
   majorVersion = "4";
-  minorVersion = "4";
-  versionSuffix = "ga6";
+  minorVersion = "5";
+  versionSuffix = "ga5";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "x3270";
@@ -33,11 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${finalAttrs.version}-src.tgz";
-    hash = "sha256-hDju5ZeVzTv78ZYwUzabmqMK9rheTZJ7clTSTpkkM7E=";
+    hash = "sha256-AVdvpYWYzN09Nm/r+u9h49Hek+tgqT+axrpfr4QUTG8=";
   };
 
   postPatch = ''
     patchShebangs .
+    substituteInPlace Common/mkversion.py --replace-fail "int(os.environ['SOURCE_DATE_EPOCH'])" "1"
   '';
 
   buildFlags = lib.optional stdenv.hostPlatform.isLinux "unix";
