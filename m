From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pinentry_mac: silence pointer warnings to fix build with Clang 23
Date: Tue, 24 Nov 2026 14:32:10 +0000
Message-ID: <592592.patch.94557c59ad38@nixpkgs.nixlore.dev>
In-Reply-To: <592592@nixpkgs.nixlore.dev>
References: <592592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592592/commits/94557c59ad380119f7422e5146a9917971b04028
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/mac.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 9e862930f596..61507934133a 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -54,6 +54,9 @@ stdenv.mkDerivation rec {
     "--with-libassuan-prefix=${libassuan.dev}"
   ];
 
+  # Silence incompatible pointer types errors building KeychainSupport.m.
+  env.OBJCFLAGS = "-Wno-error=incompatible-pointer-types";
+
   installPhase = ''
     mkdir -p $out/Applications $out/bin
     mv macosx/pinentry-mac.app $out/Applications
