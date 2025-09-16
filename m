From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] osm2xmap: drop
Date: Tue, 16 Sep 2025 03:17:35 +0000
Message-ID: <443325.patch.5ec1665962fd@nixpkgs.nixlore.dev>
In-Reply-To: <443325@nixpkgs.nixlore.dev>
References: <443325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443325/commits/5ec1665962fd5a7a3572a642e57c536a185712ee
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2xmap/package.nix | 47 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/os/osm2xmap/package.nix

diff --git a/pkgs/by-name/os/osm2xmap/package.nix b/pkgs/by-name/os/osm2xmap/package.nix
deleted file mode 100644
index 292b4884711a..000000000000
--- a/pkgs/by-name/os/osm2xmap/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libroxml,
-  proj_7,
-  yaml-cpp_0_3,
-  boost,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "osm2xmap";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    sha256 = "1d3f18wzk240yp0q8i2vskhcfj5ar61s4hw83vgps0wr2aglph3w";
-    repo = "osm2xmap";
-    owner = "sembruk";
-    rev = "v${version}";
-  };
-
-  makeFlags = [
-    "GIT_VERSION=${version}"
-    "GIT_TIMESTAMP="
-    "SHAREDIR=${placeholder "out"}/share/osm2xmap/"
-    "INSTALL_BINDIR=${placeholder "out"}/bin"
-    "INSTALL_MANDIR=${placeholder "out"}/share/man/man1"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H";
-
-  buildInputs = [
-    libroxml
-    proj_7
-    yaml-cpp_0_3
-    boost
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/sembruk/osm2xmap";
-    description = "Converter from OpenStreetMap data format to OpenOrienteering Mapper format";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.mpickering ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "osm2xmap";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d903ac3ed8b..ebf5268a7f39 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1910,6 +1910,7 @@ mapAliases {
   oraclejdk8distro = throw "All Oracle JDKs and JREs were dropped due to being unmaintained and heavily insecure. OpenJDK provides compatible replacements for JDKs and JREs."; # Added 2024-11-01
   oraclejdk11 = throw "All Oracle JDKs and JREs were dropped due to being unmaintained and heavily insecure. OpenJDK provides compatible replacements for JDKs and JREs."; # Added 2024-11-01
   OSCAR = oscar; # Added 2024-06-12
+  osm2xmap = throw "osm2xmap has been removed, as it is unmaintained upstream and depended on old dependencies with broken builds"; # Added 2025-09-16
   osxfuse = throw "'osxfuse' has been renamed to/replaced by 'macfuse-stubs'"; # Converted to throw 2024-10-17
   overrideSDK = "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
   ovn-lts = throw "ovn-lts has been removed. Please use the latest version available under ovn"; # Added 2024-08-24
