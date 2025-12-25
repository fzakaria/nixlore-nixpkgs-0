From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxlint: specify tag in updateScript
Date: Thu, 25 Dec 2025 04:24:33 +0000
Message-ID: <474006.patch.6db224587c40@nixpkgs.nixlore.dev>
In-Reply-To: <474006@nixpkgs.nixlore.dev>
References: <474006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474006/commits/6db224587c405f47737549ba725241a415753ad6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has multiple tag patterns like `oxfmt_*``, `crates_*``, and `apps_*`.
Specify the tag to select the right one.
---
 pkgs/by-name/ox/oxlint/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index f604e36a4aec..ae0a3cd2a52c 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -38,7 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^oxlint_v([0-9.]+)$" ];
+  };
 
   meta = {
     description = "Collection of JavaScript tools written in Rust";
