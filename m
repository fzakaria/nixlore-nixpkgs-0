From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otio: drop
Date: Thu, 27 Nov 2025 14:12:03 +0000
Message-ID: <465618.patch.9d1ba324cce8@nixpkgs.nixlore.dev>
In-Reply-To: <465618@nixpkgs.nixlore.dev>
References: <465618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465618/commits/9d1ba324cce8c3d0570370d39e31b690eb4968c7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicates opentimelineio, unused.
---
 pkgs/by-name/ot/otio/package.nix | 48 --------------------------------
 1 file changed, 48 deletions(-)
 delete mode 100644 pkgs/by-name/ot/otio/package.nix

diff --git a/pkgs/by-name/ot/otio/package.nix b/pkgs/by-name/ot/otio/package.nix
deleted file mode 100644
index efcb1fb0f8ed..000000000000
--- a/pkgs/by-name/ot/otio/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  imath,
-  python3,
-  rapidjson,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "otio";
-  version = "0.17.0";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenTimelineIO";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  buildInputs = [
-    imath
-    rapidjson
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "OTIO_PYTHON_INSTALL" false)
-    (lib.cmakeBool "OTIO_DEPENDENCIES_INSTALL" false)
-    (lib.cmakeBool "OTIO_FIND_IMATH" true)
-    (lib.cmakeBool "OTIO_SHARED_LIBS" true)
-    (lib.cmakeBool "OTIO_AUTOMATIC_SUBMODULES" false)
-  ];
-
-  meta = {
-    description = "Interchange format and API for editorial cut information";
-    homepage = "http://opentimeline.io/";
-    changelog = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ liberodark ];
-    platforms = lib.platforms.linux;
-  };
-})
