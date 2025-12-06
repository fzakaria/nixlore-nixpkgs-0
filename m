From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flux: drop
Date: Sat, 06 Dec 2025 15:35:44 +0000
Message-ID: <468452.patch.206abdccf92f@nixpkgs.nixlore.dev>
In-Reply-To: <468452@nixpkgs.nixlore.dev>
References: <468452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468452/commits/206abdccf92fcb86180fd1a7560991c03e39d31a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux/package.nix | 31 -------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/fl/flux/package.nix

diff --git a/pkgs/by-name/fl/flux/package.nix b/pkgs/by-name/fl/flux/package.nix
deleted file mode 100644
index db3d3a9a8ae0..000000000000
--- a/pkgs/by-name/fl/flux/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "flux";
-  version = "2013-09-20";
-
-  src = fetchFromGitHub {
-    owner = "deniskropp";
-    repo = "flux";
-    rev = "e45758aa9384b9740ff021ea952399fd113eb0e9";
-    sha256 = "11f3ypg0sdq5kj69zgz6kih1yrzgm48r16spyvzwvlswng147410";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  meta = with lib; {
-    description = "Interface description language used by DirectFB";
-    mainProgram = "fluxcomp";
-    homepage = "https://github.com/deniskropp/flux";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 68967a555731..1bc24be59855 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -593,6 +593,7 @@ mapAliases {
   flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
   flutter327 = throw "flutter327 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
+  flux = throw "'flux' has been removed due to lack of maintenance upstream and unmaintained in Nixpkgs"; # Added 2025-12-06
   fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   follow = warnAlias "follow has been renamed to folo" folo; # Added 2025-05-18
   forceSystem = warnAlias "forceSystem is deprecated in favour of explicitly importing Nixpkgs" (
