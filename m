From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starship-sf64: fix building with fmt_12
Date: Sun, 16 Aug 2026 02:24:14 +0000
Message-ID: <553186.patch.64173aa07c6e@nixpkgs.nixlore.dev>
In-Reply-To: <553186@nixpkgs.nixlore.dev>
References: <553186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553186/commits/64173aa07c6e48896739f3a88f1d4a27d625184b
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spdlog pulls in fmt_12 now
---
 pkgs/by-name/st/starship-sf64/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/st/starship-sf64/package.nix b/pkgs/by-name/st/starship-sf64/package.nix
index e0aabc29488d..9e65e91818e1 100644
--- a/pkgs/by-name/st/starship-sf64/package.nix
+++ b/pkgs/by-name/st/starship-sf64/package.nix
@@ -201,6 +201,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "\''${STB_DIR}" "$(readlink -f ./stb)"
   '';
 
+  postPatch = ''
+    # fix building with fmt_12
+    substituteInPlace tools/Torch/lib/miniz/zip_file.hpp \
+      --replace-fail '#include <cstdint>' '#include <cstdint>''\n#include <cstring>'
+  '';
+
   postBuild = ''
     cp ${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt gamecontrollerdb.txt
     ./TorchExternal/src/TorchExternal-build/torch pack ../port starship.o2r o2r
