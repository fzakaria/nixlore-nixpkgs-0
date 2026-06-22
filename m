From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcmysky: fix i686-linux tests
Date: Mon, 22 Jun 2026 12:10:17 +0000
Message-ID: <534233.patch.0920d74f8b6c@nixpkgs.nixlore.dev>
In-Reply-To: <534233@nixpkgs.nixlore.dev>
References: <534233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534233/commits/0920d74f8b6cea73b073dd321e6ca8956534ed6d
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcmysky/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/calcmysky/package.nix b/pkgs/by-name/ca/calcmysky/package.nix
index aa0f2562fcf8..a0d3dd718cd2 100644
--- a/pkgs/by-name/ca/calcmysky/package.nix
+++ b/pkgs/by-name/ca/calcmysky/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isi686 {
+    CFLAGS = "-mfpmath=sse -msse2";
+    CXXFLAGS = "-mfpmath=sse -msse2";
+  };
+
   cmakeFlags = [ "-DQT_VERSION=6" ];
 
   doCheck = true;
