From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humility: drop
Date: Thu, 26 Nov 2026 20:46:07 +0000
Message-ID: <593830.patch.dadaf615b1b5@nixpkgs.nixlore.dev>
In-Reply-To: <593830@nixpkgs.nixlore.dev>
References: <593830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593830/commits/dadaf615b1b5228807b5616854896bc555cf64f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 4c8dc4533d33b27dd7236e3e28f40df47cd956a4)
---
 pkgs/by-name/hu/humility/package.nix | 43 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/hu/humility/package.nix

diff --git a/pkgs/by-name/hu/humility/package.nix b/pkgs/by-name/hu/humility/package.nix
deleted file mode 100644
index 2dfa7dd81007..000000000000
--- a/pkgs/by-name/hu/humility/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  libusb1,
-  libftdi,
-  cargo-readme,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "humility";
-  version = "0-unstable-2025-02-25";
-
-  nativeBuildInputs = [
-    pkg-config
-    cargo-readme
-  ];
-  buildInputs = [
-    libusb1
-    libftdi
-  ];
-
-  src = fetchFromGitHub {
-    owner = "oxidecomputer";
-    repo = "humility";
-    rev = "4e9b9f9efb455d62b44345b7c8659dcd962c73da";
-    sha256 = "sha256-BzLduU2Wu4UhmgDvvuCEXsABO/jPC7AjptDW8/zePEk=";
-  };
-
-  cargoHash = "sha256-GZkHPoDKiqTVwRAWXXbELXC1I/KRO+9sshY8/rGbA4A=";
-
-  # Prevent building and installing xtask, as it's a developer utility not intended for the end user
-  cargoBuildFlags = [ "-p humility-cli" ];
-
-  meta = {
-    description = "Debugger for Hubris";
-    mainProgram = "humility";
-    homepage = "https://github.com/oxidecomputer/humility";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ therishidesai ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4b04fd63e042..ead4e77b177f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1266,6 +1266,7 @@ mapAliases {
   httpfs2 = throw "'httpfs2' has been removed as it was unmaintained upstream"; # Added 2026-05-31
   httplz = throw "'httplz' has been removed as it was unmaintained upstream"; # Added 2026-04-25
   hubicfuse = throw "'hubicfuse' has been removed as the hubic service was discontinued and the project is unmaintained upstream"; # Added 2026-05-08
+  humility = throw "'humility' has been removed as it was broken and its package installed no binary"; # Added 2026-11-25
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
   hyena = throw "'hyena' has been removed, as it is archived upstream and relies on gtk2"; # Added 2026-07-28
