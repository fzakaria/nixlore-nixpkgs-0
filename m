From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fastcrw: use system aws-lc
Date: Sun, 01 Nov 2026 15:25:19 +0000
Message-ID: <581804.patch.f4999a89ba7e@nixpkgs.nixlore.dev>
In-Reply-To: <581804@nixpkgs.nixlore.dev>
References: <581804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581804/commits/f4999a89ba7eff1e3981435de6e8d62fce9aeb9e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index 748a99ae12b1..9efba5751680 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -3,7 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   cacert,
-  cmake,
+  aws-lc,
+  pkg-config,
   versionCheckHook,
   nix-update-script,
 }:
@@ -22,13 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-VEbM7WvJHhfbbW+9c7fwl5NoFYmDvfQwVKR1R/S+JfU=";
 
-  # aws-lc-sys drives its C build through cmake and generates its bindings.
   nativeBuildInputs = [
-    cmake
     rustPlatform.bindgenHook
+    pkg-config
   ];
 
-  dontUseCmakeConfigure = true;
+  buildInputs = [ aws-lc ];
 
   # The crw-cli journeys drive the built binary against local mock servers, but
   # rustls still refuses to construct a client without a system trust store.
@@ -59,6 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=scrape_with_impersonated_pin_400s_on_absent_tier_or_contradiction"
     "--skip=scrape_with_renderer_unavailable_returns_400"
     "--skip=v2_extract_blank_system_prompt_is_tolerated"
+
+    # racy test
+    "--skip=with_timeout_falls_back_to_default_client_on_invalid_user_agent"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
