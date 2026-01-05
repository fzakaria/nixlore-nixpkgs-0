From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.same_cdi: fix build with GCC 15
Date: Mon, 05 Jan 2026 14:51:52 +0000
Message-ID: <477178.patch.f31c1a89d995@nixpkgs.nixlore.dev>
In-Reply-To: <477178@nixpkgs.nixlore.dev>
References: <477178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477178/commits/f31c1a89d995c224f9f6dea51b59e3e5a3db03c9
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix sol2 library compatibility by replacing this->construct() with
  this->emplace() (https://github.com/ThePhD/sol2/issues/1657)
- Add missing cstdint include for uint8_t
---
 pkgs/applications/emulators/libretro/cores/same_cdi.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/same_cdi.nix b/pkgs/applications/emulators/libretro/cores/same_cdi.nix
index 517fd721caea..a92e4390b89e 100644
--- a/pkgs/applications/emulators/libretro/cores/same_cdi.nix
+++ b/pkgs/applications/emulators/libretro/cores/same_cdi.nix
@@ -30,6 +30,15 @@ mkLibretroCore {
     })
   ];
 
+  postPatch = ''
+    # Fix sol2 compatibility with GCC 15 (construct -> emplace)
+    # https://github.com/ThePhD/sol2/issues/1657
+    sed -i 's/this->construct(std::forward<Args>(args)\.\.\.);/this->emplace(std::forward<Args>(args)...);/g' 3rdparty/sol2/sol/sol.hpp
+
+    # Fix missing cstdint include for uint8_t
+    sed -i '1i #include <cstdint>' src/lib/util/corestr.cpp
+  '';
+
   extraNativeBuildInputs = [ python3 ];
   extraBuildInputs = [
     alsa-lib
