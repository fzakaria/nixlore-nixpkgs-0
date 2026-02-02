From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler_1: drop
Date: Mon, 02 Feb 2026 04:00:04 +0000
Message-ID: <486154.patch.0a8855da0418@nixpkgs.nixlore.dev>
In-Reply-To: <486154@nixpkgs.nixlore.dev>
References: <486154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486154/commits/0a8855da0418e19638d2f8f1b4d20ae2aff39524
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained and has known vulnerabilities.
Upstream repo has been archived since August 2023.
---
 pkgs/by-name/wr/wrangler_1/package.nix | 52 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/wr/wrangler_1/package.nix

diff --git a/pkgs/by-name/wr/wrangler_1/package.nix b/pkgs/by-name/wr/wrangler_1/package.nix
deleted file mode 100644
index f6e1237ed760..000000000000
--- a/pkgs/by-name/wr/wrangler_1/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  curl,
-  libiconv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wrangler";
-  version = "1.21.0";
-
-  src = fetchFromGitHub {
-    owner = "cloudflare";
-    repo = "wrangler";
-    rev = "v${version}";
-    sha256 = "sha256-GfuU+g4tPU3TorzymEa9q8n4uKYsG0ZTz8rJirGOLfQ=";
-  };
-
-  cargoHash = "sha256-MJFXcmRzvzDJ8cd0WdcNiHr3Wxgp/hKO1xKRfmbxRLA=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    curl
-    libiconv
-  ];
-
-  env.OPENSSL_NO_VENDOR = 1;
-
-  # tries to use "/homeless-shelter" and fails
-  doCheck = false;
-
-  meta = {
-    description = "CLI tool designed for folks who are interested in using Cloudflare Workers";
-    mainProgram = "wrangler";
-    homepage = "https://github.com/cloudflare/wrangler";
-    knownVulnerabilities = [
-      "CVE-2026-0933: Malicious backdoor via a command injection allowing unauthorized remote code execution"
-    ];
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9357622e21cf..d083f19f6c15 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1882,6 +1882,7 @@ mapAliases {
   woof = throw "'woof' has been removed as it is broken and unmaintained upstream"; # Added 2025-09-04
   worldengine-cli = throw "'worldengine-cli' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   wpa_supplicant_ro_ssids = throw "'wpa_supplicant_ro_ssids' has been renamed to/replaced by 'wpa_supplicant'"; # Converted to throw 2025-10-27
+  wrangler_1 = throw "'wrangler_1' has been removed as it has been abandoned upstream and has known vulnerabilities, consider using 'wrangler' instead."; # Added 2026-02-01
   wrapGAppsHook = throw "'wrapGAppsHook' has been renamed to/replaced by 'wrapGAppsHook3'"; # Converted to throw 2025-10-27
   wrapGradle = throw "'wrapGradle' has been removed; use `gradle-packages.wrapGradle` or `(gradle-packages.mkGradle { ... }).wrapped` instead"; # Added 2025-11-02
   wring = throw "'wring' has been removed since it has been abandoned upstream"; # Added 2025-11-07
