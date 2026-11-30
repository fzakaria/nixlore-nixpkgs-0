From: "Matt Graham" <gadgetmg@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: Fix update to 1.1.0
Date: Mon, 30 Nov 2026 03:38:20 +0000
Message-ID: <595352.patch.21fce5f6ffa3@nixpkgs.nixlore.dev>
In-Reply-To: <595352@nixpkgs.nixlore.dev>
References: <595352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595352/commits/21fce5f6ffa385430387b03e8f03527f0db18ad8
X-GitHub-Login: gadgetmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 034ebeb3c888..dc05e7e8fa25 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -56,8 +56,8 @@
 let
   # Upstream reads these from git, which the release tarball does not ship.
   # They are purely informational: `llama-server --version`, `/props`, and the web UI.
-  buildNumber = "12359";
-  buildCommit = "b1b770d";
+  buildNumber = "12774";
+  buildCommit = "1715275";
 
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
@@ -161,8 +161,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "fortify3"
   ];
 
-  npmRoot = "ui/lib/ui";
-  npmDepsHash = "sha256-lKvSNPTG1Mh0Z+zC4yKhS/spZH+oz4BnznwhCqhrREE=";
+  npmRoot = "ui/apps/chat";
+  npmDepsHash = "sha256-5NCbd2NT4xSo5dCaLndj/FVorm82fUN3iv1BTwurMy4=";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
@@ -175,7 +175,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     pushd ${finalAttrs.npmRoot}
-    substituteInPlace package.json --replace-fail " && publint" ""
     LLAMA_BUILD_NUMBER=${buildNumber} npm run build
     popd
   '';
