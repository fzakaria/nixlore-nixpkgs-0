From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptomator: 1.19.6 -> 1.19.7
Date: Wed, 25 Nov 2026 21:26:16 +0000
Message-ID: <593296.patch.d82bfa093998@nixpkgs.nixlore.dev>
In-Reply-To: <593296@nixpkgs.nixlore.dev>
References: <593296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593296/commits/d82bfa093998a8ea8827afe26c56b05da8e2e7b9
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.19.7 only disables the JVM's Base64 intrinsics (-XX:-UseBASE64Intrinsics)
to remove the attack surface for CVE-2026-114938. The packaged JDK is the
Zulu 27 JavaFX build, which is not part of the November security release
(only the plain Linux JDKs were updated for that CVE), so carry the flag
in the wrapper to match upstream.
---
 pkgs/by-name/cr/cryptomator/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index a280c9d6a1ae..10ce29bb5b0d 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -18,13 +18,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "cryptomator";
-  version = "1.19.6";
+  version = "1.19.7";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
     tag = version;
-    hash = "sha256-g9DWxQYyfZ9Tk44jIrbFh0ee4/CXUEFVC+1AZr66QSo=";
+    hash = "sha256-l2A/C1FuxOs6SvW7j7uHM89cZb9ljNpcEO9DvBKr21s=";
   };
 
   mvnJdk = jdk;
@@ -68,6 +68,7 @@ maven.buildMavenPackage rec {
       --add-flags "-Dcryptomator.appVersion='${version}'" \
       --add-flags "-Djava.net.useSystemProxies=true" \
       --add-flags "-Xss20m" \
+      --add-flags "-XX:-UseBASE64Intrinsics" \
       --add-flags "-Xmx512m" \
       --add-flags "-Dcryptomator.disableUpdateCheck=true" \
       --add-flags "-Dcryptomator.integrationsLinux.trayIconsDir='$out/share/icons/hicolor/symbolic/apps'" \
