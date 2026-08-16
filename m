From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spaghettikart: fix building with fmt_12
Date: Sun, 16 Aug 2026 02:24:13 +0000
Message-ID: <553186.patch.100f7f42007b@nixpkgs.nixlore.dev>
In-Reply-To: <553186@nixpkgs.nixlore.dev>
References: <553186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553186/commits/100f7f42007bf2b346957a8893f7e5d46ec228d6
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spdlog pulls in fmt_12 now
---
 pkgs/by-name/sp/spaghettikart/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index 0d8068583ed5..bd4f62496b24 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -239,6 +239,10 @@ stdenv.mkDerivation (finalAttrs: {
     # We need to use GetAppDirectoryPath on nix or else it crashes
     substituteInPlace src/port/GameExtractor.cpp \
     --replace-fail "const std::string assets_path = Ship::Context::GetAppBundlePath();" "const std::string assets_path = Ship::Context::GetAppDirectoryPath();"
+
+    # fix building with fmt_12
+    substituteInPlace torch/lib/miniz/zip_file.hpp \
+    --replace-fail '#include <cstdint>' '#include <cstdint>''\n#include <cstring>'
   '';
 
   postBuild = ''
