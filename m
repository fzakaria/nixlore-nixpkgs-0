From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/51] libsoup: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:08 +0000
Message-ID: <488870.patch.4d81904e1890@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/4d81904e1890cf68b8d445e9cce236b4a850bc72
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsoup/3.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 0611a148e706..391486612657 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
   ];
 
   # TODO: For some reason the pkg-config setup hook does not pick this up.
-  PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
+  env.PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
 
   # HSTS tests fail.
   doCheck = false;
