From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:34:55 +0000
Message-ID: <577799.patch.1311bf0a479e@nixpkgs.nixlore.dev>
In-Reply-To: <577799@nixpkgs.nixlore.dev>
References: <577799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577799/commits/1311bf0a479e5b4ab02044836511b9e6b67fe5dd
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ms/mstflint/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 0c29703bfa22..0c98e515e8f6 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cacert,
   rdma-core,
   openssl,
   zlib,
@@ -116,6 +117,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postInstall = lib.optionalString (!onlyFirmwareUpdater) ''
+    rm $out/etc/mstflint/ca-bundle.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/mstflint/ca-bundle.crt
+  '';
+
   hardeningDisable = [ "format" ];
 
   dontDisableStatic = true; # the build fails without this. should probably be reported upstream
