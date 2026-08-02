From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: Remove
Date: Sun, 02 Aug 2026 09:28:41 +0000
Message-ID: <548373.patch.42737a90aed5@nixpkgs.nixlore.dev>
In-Reply-To: <548373@nixpkgs.nixlore.dev>
References: <548373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548373/commits/42737a90aed5e7bead017107a3d1d657a309eb88
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/go/goshs/package.nix | 55 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/go/goshs/package.nix

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
deleted file mode 100644
index 34448c0dcbbc..000000000000
--- a/pkgs/by-name/go/goshs/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "goshs";
-  version = "2.1.4";
-
-  src = fetchFromGitHub {
-    owner = "goshs-labs";
-    repo = "goshs";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8xSYdLO+2AB044sV3JJw0RXB0RuLQ7eIzWvwgoJdp5k=";
-  };
-
-  vendorHash = "sha256-yKNJHs6A7Du9NvGOpwaDmABz6SBMPVzJNoQb7W32IfA=";
-
-  ldflags = [ "-s" ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  preCheck = ''
-    # Possible race condition
-    rm integration/integration_test.go
-    # This is handled by nixpkgs
-    rm update/update_test.go
-  '';
-
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    # utils_test.go:62: route ip+net: no such network interface
-    # does not work in sandbox even with __darwinAllowLocalNetworking
-    "-skip=^TestGetIPv4Addr$"
-  ];
-
-  versionCheckProgramArg = [ "-v" ];
-
-  meta = {
-    description = "Simple, yet feature-rich web server written in Go";
-    homepage = "https://goshs.de";
-    changelog = "https://github.com/goshs-labs/goshs/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      fab
-      matthiasbeyer
-      seiarotg
-    ];
-    mainProgram = "goshs";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff1955159be6..951debd2d466 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -998,6 +998,7 @@ mapAliases {
   goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
   goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
+  goshs = throw "'goshs' has been removed as it was a constant source of CVEs"; # Added 2026-08-02
   gosmore = throw "'gosmore' has been removed as it was unmaintained and relied on gtk2"; # Added 2026-07-26
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
