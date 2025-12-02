From: "tilpner" <git@tilpner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: drop USE_QUIC_OPENSSL_COMPAT for openssl >= 3.5.2
Date: Tue, 02 Dec 2025 05:42:54 +0000
Message-ID: <467028.patch.e6f7d66638cc@nixpkgs.nixlore.dev>
In-Reply-To: <467028@nixpkgs.nixlore.dev>
References: <467028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467028/commits/e6f7d66638ccd2cad7327ae177345af81b14d12b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a75d944cbbe13f9d1abc58379e17bf22996adf15)
---
 nixos/tests/haproxy.nix             | 3 ---
 pkgs/by-name/ha/haproxy/package.nix | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
index 4b7f26765752..24c355788a38 100644
--- a/nixos/tests/haproxy.nix
+++ b/nixos/tests/haproxy.nix
@@ -8,9 +8,6 @@
         services.haproxy = {
           enable = true;
           config = ''
-            global
-              limited-quic
-
             defaults
               mode http
               timeout connect 10s
diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 67a6bbe0ffc9..ad0e4f3f9728 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (sslLibrary == "aws-lc") [
     "USE_OPENSSL_AWSLC=true"
   ]
-  ++ lib.optionals (sslLibrary == "openssl") [
+  ++ lib.optionals (sslLibrary == "openssl" && lib.versionOlder openssl.version "3.5.2") [
     "USE_QUIC_OPENSSL_COMPAT=yes"
   ]
   ++ lib.optionals (sslLibrary == "wolfssl") [
