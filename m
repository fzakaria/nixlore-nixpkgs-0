From: "Jade" <git@ahri.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo: fix version reported by core/periphery
Date: Sun, 06 Sep 2026 09:32:26 +0000
Message-ID: <560479.patch.ecc14e71014a@nixpkgs.nixlore.dev>
In-Reply-To: <560479@nixpkgs.nixlore.dev>
References: <560479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560479/commits/ecc14e71014a1478187d0a78e3c21a84e79c7da5
X-GitHub-Login: gnosticJade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Komodo changed to build-time versioning in moghtech/komodo#1605. I missed this in my PR #560133 as it was only shown in the commit log, not changelog. This fix sets the workspace.version to be equivalent to {finalAttrs.version}, replicating the behavior of `cargo set-version` in their Dockerfile builds.
---
 pkgs/by-name/ko/komodo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
index 3164bd7b8dd3..29a4533d0870 100644
--- a/pkgs/by-name/ko/komodo/package.nix
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -29,6 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # > error: doctest failed, to rerun pass `-p komodo_client --doc`
   doCheck = false;
 
+  # upstream moved to build-time versioning in moghtech/komodo#1605
+  # this sets [workspace.package] so binaries inherit/report correct version
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
   # xtask is a workspace-internal build helper, not a user-facing program.
   postInstall = ''
     rm -f $out/bin/xtask
