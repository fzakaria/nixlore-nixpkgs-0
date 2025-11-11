From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] log4j-sniffer: drop
Date: Tue, 11 Nov 2025 17:09:14 +0000
Message-ID: <460712.patch.e460a74fa132@nixpkgs.nixlore.dev>
In-Reply-To: <460712@nixpkgs.nixlore.dev>
References: <460712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460712/commits/e460a74fa1324cc71cd3f4e851bcf52c16d08ff7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Palantir is a fascist company and their software has no place in Nixpkgs.
---
 pkgs/by-name/lo/log4j-sniffer/package.nix | 38 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/lo/log4j-sniffer/package.nix

diff --git a/pkgs/by-name/lo/log4j-sniffer/package.nix b/pkgs/by-name/lo/log4j-sniffer/package.nix
deleted file mode 100644
index 649e4d20efdc..000000000000
--- a/pkgs/by-name/lo/log4j-sniffer/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  gitMinimal,
-}:
-
-buildGoModule rec {
-  pname = "log4j-sniffer";
-  version = "1.9.0";
-
-  src = fetchFromGitHub {
-    owner = "palantir";
-    repo = "log4j-sniffer";
-    rev = "v${version}";
-    sha256 = "sha256-pO6difzNvQvKQtRLyksXmExtQHlnnwyF3iNEmSBgUmU=";
-  };
-
-  vendorHash = null;
-
-  nativeCheckInputs = [
-    gitMinimal
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-    cd $HOME
-    git init
-  '';
-
-  meta = with lib; {
-    description = "Tool that scans archives to check for vulnerable log4j versions";
-    mainProgram = "log4j-sniffer";
-    homepage = "https://github.com/palantir/log4j-sniffer";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3ff8a0ac5048..e69dbddf5ec6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -952,6 +952,7 @@ mapAliases {
   llvmPackages_16 = throw "llvmPackages_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   llvmPackages_17 = throw "llvmPackages_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   loco-cli = throw "'loco-cli' has been renamed to/replaced by 'loco'"; # Converted to throw 2025-10-27
+  log4j-sniffer = throw "log4j-sniffer was removed because we don't package software from fascists"; # added 2025-11-11
   lowPrio = warnAlias "'lowPrio' has been removed from pkgs, use `lib.lowPrio` instead" lib.lowPrio; # Added 2025-10-30
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   luci-go = throw "luci-go has been removed since it was unused and failing to build for 5 months"; # Added 2025-08-27
