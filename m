From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cask-server: drop
Date: Wed, 04 Nov 2026 06:37:25 +0000
Message-ID: <583019.patch.5e77f4a67e8d@nixpkgs.nixlore.dev>
In-Reply-To: <583019@nixpkgs.nixlore.dev>
References: <583019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583019/commits/5e77f4a67e8d7525ce86f4ae8f1fbd502ac008c3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/Nitrux/cask-server) was
archived on 21 May 2026.
---
 pkgs/by-name/ca/cask-server/package.nix | 38 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cask-server/package.nix

diff --git a/pkgs/by-name/ca/cask-server/package.nix b/pkgs/by-name/ca/cask-server/package.nix
deleted file mode 100644
index 29b6e8e96b10..000000000000
--- a/pkgs/by-name/ca/cask-server/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  kdePackages,
-  libsForQt5,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cask-server";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "Nitrux";
-    repo = "cask-server";
-    tag = "v${finalAttrs.version}";
-    sha256 = "sha256-XUgLtZMcvzGewtUcgu7FbBCn/1zqOjWvw2AI9gUwWkc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  meta = {
-    description = "Public server and API to interface with Cask features";
-    mainProgram = "CaskServer";
-    homepage = "https://github.com/Nitrux/cask-server";
-    license = with lib.licenses; [
-      bsd2
-      lgpl21Plus
-      cc0
-    ];
-    maintainers = with lib.maintainers; [ onny ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1416ae981491..c545c1dba8da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -495,6 +495,7 @@ mapAliases {
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   carp = throw "'carp' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
+  cask-server = throw "'cask-server' has been removed due to being archived upstream"; # Added 2026-11-04
   castopod = throw "'castopod' has been removed due to lack of in-tree maintenance"; # Added 2026-10-18
   catalyst-browser = throw "'catalyst-browser' has been removed due to a lack of maintenance and not satisfying our security criteria for browsers."; # Added 2025-06-25
   cataract = throw "'cataract' has been removed due to a lack of maintenance"; # Added 2025-08-25
