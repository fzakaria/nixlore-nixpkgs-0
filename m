From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: disable code signing on Darwin
Date: Fri, 15 May 2026 11:08:53 +0000
Message-ID: <520397.patch.6ffc3b340f0b@nixpkgs.nixlore.dev>
In-Reply-To: <520397@nixpkgs.nixlore.dev>
References: <520397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520397/commits/6ffc3b340f0b421eeb3aa9549cb02ff2016f49b5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-builder attempts to find code signing identities on macOS by
spawning `security find-identity`. On public build hosts (like nix-community
Darwin builders), no Apple Developer certificates are available, causing a
`spawn EPERM` failure.

Set CSC_IDENTITY_AUTO_DISCOVERY=false to skip identity lookup gracefully.
The desktop app is still fully functional — signing is only needed for
notarized distribution outside Nix.
---
 pkgs/by-name/op/opencode-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index bfc0cf9c482c..07912651f7e7 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -54,6 +54,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     OPENCODE_CHANNEL = "prod";
     MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
     OPENCODE_DISABLE_MODELS_FETCH = true;
+    # Disable code signing on macOS. Public build hosts (Darwin) don't have
+    # Apple Developer certificates, causing electron-builder to fail with
+    # `spawn EPERM` when it tries to find identities via `security`.
+    CSC_IDENTITY_AUTO_DISCOVERY = "false";
   };
 
   postPatch = ''
