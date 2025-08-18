From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cyber: drop
Date: Mon, 18 Aug 2025 05:53:40 +0000
Message-ID: <434644.patch.5db9f627f753@nixpkgs.nixlore.dev>
In-Reply-To: <434644@nixpkgs.nixlore.dev>
References: <434644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434644/commits/5db9f627f753135e818ef26576677e2d86befd73
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are PRs upstream to support newer Zig versions, but no movement,
and the author has no GitHub activity since December:

* <https://github.com/fubark/cyber/pull/101>
* <https://github.com/fubark/cyber/pull/104>
---
 pkgs/by-name/cy/cyber/package.nix | 40 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/cy/cyber/package.nix

diff --git a/pkgs/by-name/cy/cyber/package.nix b/pkgs/by-name/cy/cyber/package.nix
deleted file mode 100644
index a2e219ef6f2e..000000000000
--- a/pkgs/by-name/cy/cyber/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zig_0_12,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cyber";
-  version = "0-unstable-2025-12-10";
-
-  src = fetchFromGitHub {
-    owner = "fubark";
-    repo = "cyber";
-    rev = "2a2298d6aa12f9136b18cd85965f4a58e484f506";
-    hash = "sha256-d81z+wUIQ/KUVa+GyXbT+E8dsG8Mdt1hZW1Qe1mmAiw=";
-  };
-
-  nativeBuildInputs = [
-    zig_0_12.hook
-  ];
-
-  zigBuildFlags = [
-    "cli"
-  ];
-
-  env = {
-    COMMIT = lib.substring 0 7 src.rev;
-  };
-
-  meta = with lib; {
-    description = "Fast, efficient, and concurrent scripting language";
-    mainProgram = "cyber";
-    homepage = "https://github.com/fubark/cyber";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    inherit (zig_0_12.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e50af8e09146..a3979b390583 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -502,6 +502,7 @@ mapAliases {
   cups-kyodialog3 = cups-kyodialog; # Added 2022-11-12
   cutemarked-ng = throw "'cutemarked-ng' has been removed due to lack of maintenance upstream. Consider using 'kdePackages.ghostwriter' instead"; # Added 2024-12-27
   cvs_fast_export = throw "'cvs_fast_export' has been renamed to/replaced by 'cvs-fast-export'"; # Converted to throw 2024-10-17
+  cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
 
   # these are for convenience, not for backward compat and shouldn't expire
   clang9Stdenv = throw "clang9Stdenv has been removed from nixpkgs"; # Added 2024-04-08
