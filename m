From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gridlock: drop
Date: Sun, 15 Feb 2026 21:22:40 +0000
Message-ID: <490832.patch.263add78feee@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/263add78feeeff8d96f2bdb089aff854c0b33113
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridlock/package.nix | 45 ----------------------------
 pkgs/top-level/aliases.nix           |  2 ++
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 2 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gridlock/package.nix

diff --git a/pkgs/by-name/gr/gridlock/package.nix b/pkgs/by-name/gr/gridlock/package.nix
deleted file mode 100644
index e3a9bc1937a1..000000000000
--- a/pkgs/by-name/gr/gridlock/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "gridlock";
-  version = "0-unstable-2023-08-29";
-
-  outputs = [
-    "out"
-    "nyarr"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "lf-";
-    repo = "gridlock";
-    rev = "a98abfa554e5f8e2b7242662c0c714b7f1d7ec29";
-    hash = "sha256-I4NGfgNX79ZhWXDeUDJyDzP2GxcNhHhazVmmmPlz5js=";
-  };
-
-  cargoHash = "sha256-CflDi1sjPBX+FOj74DWYKcg0O8Q7bnCFhzEnCrRi0g8=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  postInstall = ''
-    moveToOutput bin/nyarr $nyarr
-  '';
-
-  meta = {
-    description = "Nix compatible lockfile manager, without Nix";
-    homepage = "https://github.com/lf-/gridlock";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d050c611e58f..b61e484d5466 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -943,6 +943,7 @@ mapAliases {
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  gridlock = throw "'gridlock' has been removed as it has been unmaintained upstream since August 2023"; # Added 2026-02-15
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
@@ -1614,6 +1615,7 @@ mapAliases {
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
   nuXmv = warnAlias "'nuXmv' has been renamed to 'nuxmv'" nuxmv; # Added 2026-02-08
+  nyarr = throw "'nyarr' has been removed as it has been unmaintained upstream since August 2023"; # Added 2026-02-15
   o = throw "'o' has been renamed to/replaced by 'orbiton'"; # Converted to throw 2025-10-27
   oam-tools = throw "'oam-tools' has been become part of amass"; # Added 2025-12-21
   oathToolkit = throw "'oathToolkit' has been renamed to/replaced by 'oath-toolkit'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6030ccf0a383..cbe39244ae61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -409,8 +409,6 @@ with pkgs;
 
   enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
 
-  inherit (gridlock) nyarr;
-
   lshw-gui = lshw.override { withGUI = true; };
 
   kdePackages = callPackage ../kde { };
