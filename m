From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opendrop: drop
Date: Sun, 24 May 2026 20:02:25 +0000
Message-ID: <523747.patch.192ef8c70d48@nixpkgs.nixlore.dev>
In-Reply-To: <523747@nixpkgs.nixlore.dev>
References: <523747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523747/commits/192ef8c70d48b1f7582d5fb1a2a2f39a2ca27aa0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opendrop has seen no upstream activity since June 2024 [1] and its last
release was in April 2021 [2].

[1] https://github.com/seemoo-lab/opendrop
[2] https://github.com/seemoo-lab/opendrop/releases/tag/v0.13.0
---
 pkgs/by-name/op/opendrop/package.nix | 55 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/op/opendrop/package.nix

diff --git a/pkgs/by-name/op/opendrop/package.nix b/pkgs/by-name/op/opendrop/package.nix
deleted file mode 100644
index 1e2d1cb28e6e..000000000000
--- a/pkgs/by-name/op/opendrop/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  writableTmpDirAsHomeHook,
-  openssl,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "opendrop";
-  version = "0.13.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "seemoo-lab";
-    repo = "opendrop";
-    tag = "v${version}";
-    hash = "sha256-4FeVQO7Z6t9mjIgesdjKx4Mi+Ro5EVGJpEFjCvB2SlA=";
-  };
-
-  nativeBuildInputs = [
-    # Tests fail if I put it on buildInputs
-    openssl
-  ];
-
-  dependencies = with python3Packages; [
-    fleep
-    ifaddr
-    libarchive-c
-    pillow
-    requests-toolbelt
-    setuptools
-    zeroconf
-  ];
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath nativeBuildInputs}"
-  ];
-
-  checkInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
-
-  meta = {
-    description = "Open Apple AirDrop implementation written in Python";
-    homepage = "https://owlink.org/";
-    changelog = "https://github.com/seemoo-lab/opendrop/releases/tag/${src.rev}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "opendrop";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd04ac39ad95..8357ab09d3f9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1732,6 +1732,7 @@ mapAliases {
   opencollada-blender = throw "opencollada-blender has been removed, as it is unmaintained upstream"; # Added 2026-04-26
   opencolorio_1 = throw "'opencolorio_1' has been removed. Use opencolorio instead"; # Added 2026-01-03
   openconnect_gnutls = throw "'openconnect_gnutls' has been renamed to/replaced by 'openconnect'"; # Converted to throw 2025-10-27
+  opendrop = throw "'opendrop' has been removed as it was unmaintained upstream"; # Added 2026-05-24
   openexr_3 = throw "'openexr_3' has been renamed to/replaced by 'openexr'"; # Converted to throw 2025-10-27
   opengfw = throw "'opengfw' has been removed because the upstream repository was deleted"; # Added 2026-03-16
   openhmd = throw "'openhmd' has been removed due to being unmaintained upstream"; # Added 2025-11-05
