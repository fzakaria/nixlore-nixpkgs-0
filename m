From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: fix build
Date: Sat, 07 Nov 2026 14:23:58 +0000
Message-ID: <584509.patch.f80d93217122@nixpkgs.nixlore.dev>
In-Reply-To: <584509@nixpkgs.nixlore.dev>
References: <584509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584509/commits/f80d93217122bc591a5a3567a012c43e035b6c8e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 08206b276992..ac83ad5346e4 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -3,23 +3,40 @@
   cacert,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  aws-lc,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-cli";
   version = "1.0.14";
+
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
     hash = "sha256-3SotRkEDIrI3hgYFjAkkKhCZoD/woXreLshBaLr0Y2c=";
   };
+
   cargoHash = "sha256-/vYb083UVPDZQpDWh16XkMWk+n9081OiV9S1i1om5zQ=";
+
   __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
   # `Result::unwrap()` on an `Err` value: Network(reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") })
   nativeCheckInputs = [ cacert ];
+
   doInstallCheck = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Stalwart Command Line Interface";
     longDescription = ''
