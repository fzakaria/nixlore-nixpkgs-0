From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oxlint: add updateScript
Date: Mon, 04 Aug 2025 10:18:20 +0000
Message-ID: <430878.patch.8b289ae763c7@nixpkgs.nixlore.dev>
In-Reply-To: <430878@nixpkgs.nixlore.dev>
References: <430878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430878/commits/8b289ae763c73234b039a2eb02032d8a496f9424
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 7aa525e3a523..027d965aa245 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   rust-jemalloc-sys,
   versionCheckHook,
 }:
@@ -35,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Collection of JavaScript tools written in Rust";
     homepage = "https://github.com/oxc-project/oxc";
