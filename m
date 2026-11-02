From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/55] davinci-resolve: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:25 +0000
Message-ID: <582104.patch.e8d5836ff86d@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/e8d5836ff86debac8bd1d0dade1da15f40d575c9
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index c331aad41da5..2349f021d79d 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -85,13 +85,11 @@ let
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
             nativeBuildInputs = [
+              cacert
               curl
               jq
             ];
 
-            # ENV VARS
-            SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
             # Get linux.downloadId from HTTP response on https://www.blackmagicdesign.com/products/davinciresolve
             REFERID = "263d62f31cbb49e0868005059abcb0c9";
             DOWNLOADSURL = "https://www.blackmagicdesign.com/api/support/us/downloads.json";
