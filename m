From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coc-yank: fix build with nodejs_24
Date: Wed, 31 Dec 2025 04:58:39 +0000
Message-ID: <475485.patch.e2e843b3966d@nixpkgs.nixlore.dev>
In-Reply-To: <475485@nixpkgs.nixlore.dev>
References: <475485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475485/commits/e2e843b3966d300dc6d743da88a6cc808943b99d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-yank/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/coc-yank/package.nix b/pkgs/by-name/co/coc-yank/package.nix
index e6e433f48e85..f292dbb1558b 100644
--- a/pkgs/by-name/co/coc-yank/package.nix
+++ b/pkgs/by-name/co/coc-yank/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildNpmPackage,
+  nodejs_22,
   fetchFromGitHub,
   nix-update-script,
   esbuild,
@@ -43,6 +44,9 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-ISHILT/FBy2Y0UWaQkjMm5ZsYacNt3M54IJ8ckYjq3A=";
 
+  # https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   nativeBuildInputs = [ esbuild' ];
 
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
