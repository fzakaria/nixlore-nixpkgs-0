From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libloot: fix build
Date: Thu, 01 Jan 2026 21:56:54 +0000
Message-ID: <476051.patch.b2dd5ebeba4c@nixpkgs.nixlore.dev>
In-Reply-To: <476051@nixpkgs.nixlore.dev>
References: <476051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476051/commits/b2dd5ebeba4cc503caad40db2461001fac34068a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libloot/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
index 83c66c1bd578..65940b449752 100644
--- a/pkgs/by-name/li/libloot/package.nix
+++ b/pkgs/by-name/li/libloot/package.nix
@@ -119,7 +119,13 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "loot";
       repo = "yaml-cpp";
       tag = "0.8.0+merge-key-support.2";
-      hash = "sha256-whYorebrLiDeO75LC2SMUX/8OD528BR0+DEgnJxxpoQ=";
+
+      # fixes error: 'uint16_t' was not declared in this scope
+      postFetch = ''
+        sed -e '1i #include <cstdint>' -i "$out/src/emitterutils.cpp"
+      '';
+
+      hash = "sha256-5xbqOI4L3XCqx+4k6IcZUwOdHAfbBy7nZgRKGkRJabQ=";
     };
 
     buildRustFFIPackage =
