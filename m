From: "junknewera" <163715534+junknewera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: disable PIE for static builds
Date: Thu, 15 Oct 2026 23:12:08 +0000
Message-ID: <574640.patch.de169d01dc50@nixpkgs.nixlore.dev>
In-Reply-To: <574640@nixpkgs.nixlore.dev>
References: <574640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574640/commits/de169d01dc50c7e8ec05c710343d85a285f9fbde
X-GitHub-Login: junknewera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes static binaries crashing at startup on aarch64 due to
unapplied PIE relocations.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/qe/qemu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..22397560abc0 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -350,7 +350,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!pluginsSupport) "--disable-plugins"
   ++ lib.optional (!enableBlobs) "--disable-install-blobs"
   ++ lib.optional userOnly "--disable-system"
-  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "--static"
+    "--disable-pie"
+  ];
 
   dontWrapGApps = true;
 
