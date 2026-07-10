From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ustream-ssl: move args out of all-packages.nix
Date: Fri, 10 Jul 2026 00:12:21 +0000
Message-ID: <540149.patch.6e764c462beb@nixpkgs.nixlore.dev>
In-Reply-To: <540149@nixpkgs.nixlore.dev>
References: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149/commits/6e764c462bebee7a92e26b038574833dfefee73f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ustream-ssl/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                    | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ustream-ssl/default.nix b/pkgs/development/libraries/ustream-ssl/default.nix
index e787cdf8adc5..cbd30f972fb1 100644
--- a/pkgs/development/libraries/ustream-ssl/default.nix
+++ b/pkgs/development/libraries/ustream-ssl/default.nix
@@ -5,7 +5,8 @@
   cmake,
   pkg-config,
   libubox-nossl,
-  ssl_implementation,
+  ssl_implementation ? openssl,
+  openssl,
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da82c5e594b8..db53f608389d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5548,7 +5548,7 @@ with pkgs;
 
   inherit (cosmopolitan) cosmocc;
 
-  ustream-ssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = openssl; };
+  ustream-ssl = callPackage ../development/libraries/ustream-ssl { };
 
   ustream-ssl-mbedtls = callPackage ../development/libraries/ustream-ssl {
     ssl_implementation = mbedtls;
