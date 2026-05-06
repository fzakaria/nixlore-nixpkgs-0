From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] yojimbo: drop
Date: Wed, 06 May 2026 20:19:15 +0000
Message-ID: <517426.patch.582879a1327d@nixpkgs.nixlore.dev>
In-Reply-To: <517426@nixpkgs.nixlore.dev>
References: <517426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517426/commits/582879a1327dd454988315b7b9c882fbe2735698
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uses mbedtls_2 which is EOL and also build is broken.
---
 pkgs/by-name/yo/yojimbo/package.nix           | 66 -------------------
 .../silence-uninitialized-warning.patch       | 13 ----
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/yo/yojimbo/package.nix
 delete mode 100644 pkgs/by-name/yo/yojimbo/silence-uninitialized-warning.patch

diff --git a/pkgs/by-name/yo/yojimbo/package.nix b/pkgs/by-name/yo/yojimbo/package.nix
deleted file mode 100644
index d2493df0cb41..000000000000
--- a/pkgs/by-name/yo/yojimbo/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  premake5,
-  doxygen,
-  libsodium,
-  mbedtls_2,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yojimbo";
-  version = "1.2.3";
-
-  src = fetchFromGitHub {
-    owner = "mas-bandwidth";
-    repo = "yojimbo";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-GMYkWQTwHm7fGRSTIt2phv01CjEcw0l4iPQD4uTQ5yM=";
-  };
-
-  nativeBuildInputs = [
-    premake5
-    doxygen
-  ];
-  propagatedBuildInputs = [
-    libsodium
-    mbedtls_2
-  ];
-
-  patches = [
-    # https://github.com/mas-bandwidth/serialize/pull/6
-    ./silence-uninitialized-warning.patch
-  ];
-
-  postBuild = ''
-    doxygen doxygen.config
-  '';
-
-  installPhase = ''
-    install -Dm755 -t $out/lib bin/libyojimbo.a
-    cp -r -t $out include
-    mkdir -p $out/share/doc/yojimbo
-    cp -r docs/html $out/share/doc/yojimbo
-  '';
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Network library for client/server games with dedicated servers";
-    longDescription = ''
-      yojimbo is a network library for client/server games with dedicated servers.
-      It's designed around the networking requirements of competitive multiplayer games like first person shooters.
-      As such it provides a time critical networking layer on top of UDP, with a client/server architecture supporting up to 64 players per-dedicated server instance.
-    '';
-    homepage = "https://github.com/mas-bandwidth/yojimbo";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.x86_64;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/yo/yojimbo/silence-uninitialized-warning.patch b/pkgs/by-name/yo/yojimbo/silence-uninitialized-warning.patch
deleted file mode 100644
index d90b7af06114..000000000000
--- a/pkgs/by-name/yo/yojimbo/silence-uninitialized-warning.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/serialize.h b/serialize.h
-index 6e977ac..4d7413d 100644
---- a/serialize/serialize.h
-+++ b/serialize/serialize.h
-@@ -1400,7 +1400,7 @@ namespace serialize
- 
-     template <typename Stream> bool serialize_float_internal( Stream & stream, float & value )
-     {
--        uint32_t int_value;
-+        uint32_t int_value = 0;
-         if ( Stream::IsWriting )
-         {
-             memcpy( (char*) &int_value, &value, 4 );
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b99ec6ad47d5..13e178fbc407 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2557,6 +2557,7 @@ mapAliases {
   yarn2nix = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   yarn2nix-moretea = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
+  yojimbo = throw "'yojimbo' has been removed as it used an EOL TLS library and was broken."; # Added 2026-05-06
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
   youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
