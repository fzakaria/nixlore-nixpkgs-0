From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Openshell: 0.0.36 -> 0.0.116
Date: Sun, 30 Aug 2026 17:08:26 +0000
Message-ID: <558109.patch.d07f35fa448b@nixpkgs.nixlore.dev>
In-Reply-To: <558109@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109/commits/d07f35fa448b3170db74d0d259f50ddf02c7afc0
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index bc0c1885360f..06b983da14e5 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openshell";
-  version = "0.0.36";
+  version = "0.0.116";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "OpenShell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AnZliQrn5kwaVJw1LEorT+VPtIk2NIbVY0QISxfnORs=";
+    hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
   };
 
-  cargoHash = "sha256-kmmzzph39KaAXkEbjOHMoTRltX2ttqxtHppb6apoSSs=";
+  cargoHash = "sha256-WVoB7tf1ZxjCo/4sRvKRy8yA0M+R+EjZVkbxr3LHGwQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -39,9 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # fill in package version to Cargo
     substituteInPlace Cargo.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-    # only build openshell-cli crate
+    # After the breaking change we need to build the CLI, the gateway and the sandbox as it is a prerequisite for the future vm driver.
     substituteInPlace Cargo.toml \
-      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
+      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli", "crates/openshell-server", "crates/openshell-sandbox"]'
   '';
 
   env = {
