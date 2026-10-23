From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: 3.3.0 -> 3.4.0
Date: Fri, 23 Oct 2026 14:14:56 +0000
Message-ID: <577889.patch.14c1624710d4@nixpkgs.nixlore.dev>
In-Reply-To: <577889@nixpkgs.nixlore.dev>
References: <577889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577889/commits/14c1624710d4774553cc14f61fffc432a9ab3d2d
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gram/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 51b6076a2aa8..70bc6c335f93 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -18,7 +18,6 @@
   vulkan-loader,
   envsubst,
   nix-update-script,
-  cargo-about,
   versionCheckHook,
   cargo-bundle,
   git,
@@ -31,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gram";
-  version = "3.3.0";
+  version = "3.4.0";
 
   outputs = [
     "out"
@@ -47,22 +46,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GramEditor";
     repo = "gram";
     tag = finalAttrs.version;
-    hash = "sha256-9HtHVx40XCydGMXeiJIJViNAI/tItk5ccmMeglaVT3A=";
+    hash = "sha256-ri9dqB4FmLOcU2WLixb47HEqLhDQbIcDm5rkhfdHNYg=";
   };
 
-  postPatch = ''
-    # The generate-licenses script wants a specific version of cargo-about eventhough
-    # newer versions work just as well.
-    substituteInPlace script/generate-licenses \
-      --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
-  '';
-
-  cargoHash = "sha256-dAHpDdEchTaqiWtsa6u8O9qbNwTjt4ldYADzXQHgqzU=";
+  cargoHash = "sha256-0pfY7H1K6+7BnAi/ewWQz65QkiR4eRfLeCo5U4wJQok=";
 
   __structuredAttrs = true;
 
   nativeBuildInputs = [
-    cargo-about
     cmake
     pkg-config
     protobuf
@@ -108,10 +99,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     GRAM_UPDATE_EXPLANATION = "Updates are handled by nixpkgs";
   };
 
-  preBuild = ''
-    bash script/generate-licenses
-  '';
-
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
