From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-alerts: drop
Date: Wed, 07 Jan 2026 18:54:46 +0000
Message-ID: <477833.patch.9dd33f4db22c@nixpkgs.nixlore.dev>
In-Reply-To: <477833@nixpkgs.nixlore.dev>
References: <477833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477833/commits/9dd33f4db22c8b59cc673d95df3d4b637b7df0d2
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop mdbook's mdbook-alerts plugin that is deprecated and natively
supported [1] since commit f19b523d5c05 ("mdbook: 0.4.52 -> 0.5.1").

[1]: https://github.com/lambdalisue/rs-mdbook-alerts/commit/d7a11a019e656711c2bd7042fa6b6d6568c35755
---
 pkgs/by-name/md/mdbook-alerts/package.nix | 30 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/md/mdbook-alerts/package.nix

diff --git a/pkgs/by-name/md/mdbook-alerts/package.nix b/pkgs/by-name/md/mdbook-alerts/package.nix
deleted file mode 100644
index 118789c9357e..000000000000
--- a/pkgs/by-name/md/mdbook-alerts/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdbook-alerts";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "lambdalisue";
-    repo = "rs-mdbook-alerts";
-    rev = "v${version}";
-    hash = "sha256-82WbO/j9F0WKGkSkTf27dGdxdHF3OONFvn68ujWMwSM=";
-  };
-
-  cargoHash = "sha256-A+jodjynhQ6WFp/Ci5Jk0+baDx6QzJ8u+UMmLugtJUc=";
-
-  meta = {
-    description = "Preprocessor for mdbook to support the inclusion of Markdown alerts";
-    mainProgram = "mdbook-alerts";
-    homepage = "https://github.com/lambdalisue/rs-mdbook-alerts";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      brianmcgillion
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e9c2d42ceb98..2d3d3fdf8b7d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1079,6 +1079,7 @@ mapAliases {
   matrix-synapse-tools.rust-synapse-compress-state = throw "'matrix-synapse-tools.rust-synapse-compress-state' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
   matrix-synapse-tools.synadm = throw "'matrix-synapse-tools.synadm' has been renamed to/replaced by 'synadm'"; # Converted to throw 2025-10-27
   mcomix3 = throw "'mcomix3' has been renamed to/replaced by 'mcomix'"; # Converted to throw 2025-10-27
+  mdbook-alerts = throw "'mdbook-alerts' has been removed because it is deprecated and natively supported by mdbook since version 0.5.0"; # Added 2026-01-07
   mdt = throw "'mdt' has been renamed to/replaced by 'md-tui'"; # Converted to throw 2025-10-27
   mediastreamer = throw "'mediastreamer' has been moved to 'linphonePackages.mediastreamer2'"; # Added 2025-09-20
   mediastreamer-openh264 = throw "'mediastreamer-openh264' has been moved to 'linphonePackages.msopenh264'"; # Added 2025-09-20
