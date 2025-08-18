From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] clipbuzz: drop
Date: Mon, 18 Aug 2025 05:53:38 +0000
Message-ID: <434644.patch.70c8c6bdbd3f@nixpkgs.nixlore.dev>
In-Reply-To: <434644@nixpkgs.nixlore.dev>
References: <434644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434644/commits/70c8c6bdbd3f2fc33e66b6cc895b78f8c443351b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/clipbuzz/default.nix | 33 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  4 ----
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/tools/misc/clipbuzz/default.nix

diff --git a/pkgs/tools/misc/clipbuzz/default.nix b/pkgs/tools/misc/clipbuzz/default.nix
deleted file mode 100644
index 8b09430b52ae..000000000000
--- a/pkgs/tools/misc/clipbuzz/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  libX11,
-  libXfixes,
-  zig,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clipbuzz";
-  version = "2.0.1";
-
-  src = fetchzip {
-    url = "https://trong.loang.net/~cnx/clipbuzz/snapshot/clipbuzz-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2//IwthAjGyVSZaXjgpM1pUJGYWZVkrJ6JyrVbzOtr8=";
-  };
-
-  nativeBuildInputs = [ zig.hook ];
-
-  buildInputs = [
-    libX11
-    libXfixes
-  ];
-
-  meta = {
-    description = "Buzz on new X11 clipboard events";
-    homepage = "https://trong.loang.net/~cnx/clipbuzz";
-    license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.McSinyx ];
-    mainProgram = "clipbuzz";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e399b3a5f936..e50af8e09146 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -457,6 +457,7 @@ mapAliases {
   clang-sierraHack = throw "clang-sierraHack has been removed because it solves a problem that no longer seems to exist. Hey, what were you even doing with that thing anyway?"; # Added 2024-10-05
   clang-sierraHack-stdenv = clang-sierraHack; # Added 2024-10-05
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
+  clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   inherit (libsForQt5.mauiPackages) clip; # added 2022-05-17
   cloudlogoffline = throw "cloudlogoffline has been removed"; # added 2025-05-18
   clwrapperFunction = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10eb1c12d1ae..9e6778a81ed3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4580,10 +4580,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  clipbuzz = callPackage ../tools/misc/clipbuzz {
-    zig = buildPackages.zig_0_12;
-  };
-
   # A minimal xar is needed to break an infinite recursion between macfuse-stubs and xar.
   # It is also needed to reduce the amount of unnecessary stuff in the Darwin bootstrap.
   xarMinimal = callPackage ../by-name/xa/xar/package.nix { e2fsprogs = null; };
