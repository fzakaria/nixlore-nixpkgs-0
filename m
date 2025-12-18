From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinact: sync go patch version
Date: Thu, 18 Dec 2025 15:07:07 +0000
Message-ID: <472064.patch.6c3d094fd1b3@nixpkgs.nixlore.dev>
In-Reply-To: <472064@nixpkgs.nixlore.dev>
References: <472064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472064/commits/6c3d094fd1b3add138d8091e6ee9020d093dd8ee
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adjustment aims to improve compatibility with updateScript.
---
 pkgs/by-name/pi/pinact/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 0b7ed9e18bcf..002f515ed2a6 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  go,
   buildGoModule,
   installShellFiles,
   versionCheckHook,
@@ -24,6 +25,16 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-EqfhHy9OUiaoCI/VFjUJlm917un3Lf4/cUmeHG7w9Bg=";
 
+  # Upstream updates the Go version quickly. In nixpkgs, these updates remain in the staging branch for a while before reaching master.
+  # This adjusts go.mod to match the version available in nixpkgs, but only if they share the same major/minor version.
+  postPatch = ''
+    mod_major_minor="$(grep --only-matching --perl-regexp '^go \K([0-9]+\.[0-9]+)' go.mod)"
+
+    if [[ "$mod_major_minor" == '${lib.versions.majorMinor go.version}' ]]; then
+      '${lib.getExe go}' mod edit -go='${go.version}'
+    fi
+  '';
+
   env.CGO_ENABLED = 0;
 
   doCheck = true;
