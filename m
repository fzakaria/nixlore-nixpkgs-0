From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidsvn: drop
Date: Thu, 03 Sep 2026 09:02:18 +0000
Message-ID: <559453.patch.88f791ad688a@nixpkgs.nixlore.dev>
In-Reply-To: <559453@nixpkgs.nixlore.dev>
References: <559453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559453/commits/88f791ad688ae9b63f90a0a8ac1561dac98ed817
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/RapidSVN/RapidSVN
---
 pkgs/by-name/ra/rapidsvn/package.nix | 56 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rapidsvn/package.nix

diff --git a/pkgs/by-name/ra/rapidsvn/package.nix b/pkgs/by-name/ra/rapidsvn/package.nix
deleted file mode 100644
index 99bf1dafc63e..000000000000
--- a/pkgs/by-name/ra/rapidsvn/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  wxwidgets_3_2,
-  subversion,
-  apr,
-  aprutil,
-  python3,
-}:
-
-stdenv.mkDerivation {
-  pname = "rapidsvn";
-  version = "unstable-2021-08-02";
-
-  src = fetchFromGitHub {
-    owner = "RapidSVN";
-    repo = "RapidSVN";
-    rev = "3a564e071c3c792f5d733a9433b9765031f8eed0";
-    hash = "sha256-6bQTHAOZAP+06kZDHjDx9VnGm4vrZUDyLHZdTpiyP08=";
-  };
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace "[3.0.*]" "[3.*]"
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    wxwidgets_3_2
-    subversion
-    apr
-    aprutil
-    python3
-  ];
-
-  configureFlags = [
-    "--with-svn-include=${subversion.dev}/include"
-    "--with-svn-lib=${subversion.out}/lib"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-std=c++14";
-
-  meta = {
-    description = "Multi-platform GUI front-end for the Subversion revision system";
-    homepage = "http://rapidsvn.tigris.org/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    mainProgram = "rapidsvn";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..43269c77111d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2162,6 +2162,7 @@ mapAliases {
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
+  rapidsvn = throw "'rapidsvn' has been removed because upstream archived the project after development stopped in August 2021"; # Added 2026-09-02
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
   react-native-debugger = throw "'react-native-debugger' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-02
