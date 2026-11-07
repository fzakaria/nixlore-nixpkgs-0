From: "teraflops" <michal.charaszkiewicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/44] opencode-desktop: pass OPENCODE_VERSION in build env
Date: Sat, 07 Nov 2026 05:37:07 +0000
Message-ID: <584289.patch.853c80ef2714@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/853c80ef27148e168b63868015a91d04876ca2c6
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opencode TUI package (`opencode`) defines `OPENCODE_VERSION` in its build env, but the GUI package (`opencode-desktop`) omitted it.

Without this variable, the built package has an undefined version, which causes the app to wrongly restrict access to free-tier models with the following message:

`OpenCode 1.18.0 or newer is required to use the free tier`

Aligns `opencode-desktop` with `opencode`

(cherry picked from commit 1942b6660fc8ac998a476959570108057c97bcc6)
---
 pkgs/by-name/op/opencode-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 362b7ef20c90..6a3ff5301711 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -71,6 +71,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     OPENCODE_CHANNEL = "prod";
     MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
     OPENCODE_DISABLE_MODELS_FETCH = true;
+    OPENCODE_VERSION = finalAttrs.version;
   };
 
   configurePhase = ''
