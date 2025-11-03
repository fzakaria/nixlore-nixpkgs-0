From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyemu: fix build
Date: Mon, 03 Nov 2025 18:52:04 +0000
Message-ID: <458195.patch.47344cd5ef34@nixpkgs.nixlore.dev>
In-Reply-To: <458195@nixpkgs.nixlore.dev>
References: <458195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458195/commits/47344cd5ef3439c060e5b888f06569ce2fb2523c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ti/tinyemu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ti/tinyemu/package.nix b/pkgs/by-name/ti/tinyemu/package.nix
index 2a769cb68f22..bfef099f21ea 100644
--- a/pkgs/by-name/ti/tinyemu/package.nix
+++ b/pkgs/by-name/ti/tinyemu/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-voNR8hIYGbMXL87c5csYJvoSyH2ht+2Y8mnT6AKgVVU=";
   };
 
+  postPatch = ''
+    substituteInPlace fs_wget.c \
+      --replace-fail '#include <curl/multi.h>' '#include <curl/curl.h>'
+  '';
+
   nativeBuildInputs = [ SDL ];
 
   buildInputs = [
