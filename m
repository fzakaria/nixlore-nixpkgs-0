From: "teraflops" <michal.charaszkiewicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-desktop: pass OPENCODE_VERSION in build env
Date: Tue, 13 Oct 2026 20:15:07 +0000
Message-ID: <573748.patch.1942b6660fc8@nixpkgs.nixlore.dev>
In-Reply-To: <573748@nixpkgs.nixlore.dev>
References: <573748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573748/commits/1942b6660fc8ac998a476959570108057c97bcc6
X-GitHub-Login: 7eraflops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opencode TUI package (`opencode`) defines `OPENCODE_VERSION` in its build env, but the GUI package (`opencode-desktop`) omitted it.

Without this variable, the built package has an undefined version, which causes the app to wrongly restrict access to free-tier models with the following message:

`OpenCode 1.18.0 or newer is required to use the free tier`

Aligns `opencode-desktop` with `opencode`
---
 pkgs/by-name/op/opencode-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 3957ef7939fa..63ab8f80b2c3 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -71,6 +71,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     OPENCODE_CHANNEL = "prod";
     MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
     OPENCODE_DISABLE_MODELS_FETCH = true;
+    OPENCODE_VERSION = finalAttrs.version;
   };
 
   configurePhase = ''
