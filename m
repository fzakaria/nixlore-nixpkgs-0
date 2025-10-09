From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davix: fix minimum cmake version error
Date: Thu, 09 Oct 2025 14:30:39 +0000
Message-ID: <450320.patch.e6d925d629e3@nixpkgs.nixlore.dev>
In-Reply-To: <450320@nixpkgs.nixlore.dev>
References: <450320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450320/commits/e6d925d629e35e09af5847a91985942c4302025a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

davix: fix gfal2 dependency
---
 pkgs/by-name/da/davix/package.nix | 1 +
 pkgs/by-name/gf/gfal2/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/davix/package.nix b/pkgs/by-name/da/davix/package.nix
index 5bdecbd6dff3..2a5399ff0332 100644
--- a/pkgs/by-name/da/davix/package.nix
+++ b/pkgs/by-name/da/davix/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_IPV6=${boolToUpper enableIpv6}"
     "-DENABLE_TCP_NODELAY=${boolToUpper enableTcpNodelay}"
     "-DENABLE_THIRD_PARTY_COPY=${boolToUpper enableThirdPartyCopy}"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
index 63ea071efaee..db6bce327af6 100644
--- a/pkgs/by-name/gf/gfal2/package.nix
+++ b/pkgs/by-name/gf/gfal2/package.nix
@@ -123,8 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals finalAttrs.passthru.enablePluginStatus.xrootd [
       "-DXROOTD_INCLUDE_DIR=${xrootd.dev}/include/xrootd"
-    ];
-
+    ]
+    ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
   doCheck = stdenv.hostPlatform.isLinux;
 
   checkInputs = [
