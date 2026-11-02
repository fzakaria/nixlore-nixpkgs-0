From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/55] blackmagic-desktop-video: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:07 +0000
Message-ID: <582104.patch.2e9ed384a7bb@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/2e9ed384a7bbe17a1da0c22d85372b483c9d23ed
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackmagic-desktop-video/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index f9681707d819..e4ca153f456e 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -35,13 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
         nativeBuildInputs = [
+          cacert
           curl
           jq
         ];
 
-        # ENV VARS
-        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
         DOWNLOADSURL = "https://www.blackmagicdesign.com/api/support/us/downloads.json";
 
         USERAGENT = builtins.concatStringsSep " " [
