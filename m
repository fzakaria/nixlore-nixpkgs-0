From: "Luis Alberto Santos" <lasantosr.92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Wed, 01 Oct 2025 17:14:34 +0000
Message-ID: <447785.patch.6dd8ec6dea48@nixpkgs.nixlore.dev>
In-Reply-To: <447785@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785/commits/6dd8ec6dea48c0169e27ead51eb23ad54a593cd3
X-GitHub-Login: lasantosr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index 789c6c76b03d..f105fe38466a 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -11,21 +11,26 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "intelli-shell";
-  version = "0.2.7";
+  version = "3.2.3";
 
   src = fetchFromGitHub {
     owner = "lasantosr";
     repo = "intelli-shell";
     rev = "v${version}";
-    hash = "sha256-D7hB1vKi54L7hU3TqTvzxXIr6XohfYLUTidR6wFJmfo=";
+    hash = "sha256-kwwZzuo/eH+bssSFjBWC3YwP6X/CoRPo8OCa/0wGrp8=";
   };
 
-  cargoHash = "sha256-vzmUmznY5uqPhaTzfT0KR+k2nvPmB0Jm9/N4lgzEe2E=";
+  cargoHash = "sha256-0wS751jE0VK/FaoL7WNc2OezJeDmYJNO+IKezB7Ma1Q=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "extra-features"
+  ];
+
   buildInputs = [
     libgit2
     openssl
@@ -41,7 +46,7 @@ rustPlatform.buildRustPackage rec {
     description = "Like IntelliSense, but for shells";
     homepage = "https://github.com/lasantosr/intelli-shell";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ lasantosr ];
     mainProgram = "intelli-shell";
   };
 }
