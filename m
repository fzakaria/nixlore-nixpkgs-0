From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osv-scanner: pin go.mod's go directive to nixpkgs' Go version
Date: Thu, 24 Sep 2026 20:28:10 +0000
Message-ID: <566631.patch.fb90d5eba9a2@nixpkgs.nixlore.dev>
In-Reply-To: <566631@nixpkgs.nixlore.dev>
References: <566631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566631/commits/fb90d5eba9a2c42cff0df9939e5b55212c0bba03
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go.mod can require a newer Go release than what Nixpkgs currently
packages (e.g. upstream 2.6.0 requires go >= 1.27.0, while Nixpkgs
ships 1.26.7), which fails the goModules build since GOTOOLCHAIN=local
disables auto-downloading a newer toolchain. Rewrite the `go` directive
in prePatch to match the Go version actually used to build, so future
updates aren't blocked by this.

Assisted-by: Claude Sonnet 5 (claude-sonnet-5)
---
 pkgs/by-name/os/osv-scanner/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 4637e6058e07..6b1951ae8f48 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -5,7 +5,6 @@
   testers,
   osv-scanner,
 }:
-
 buildGoModule (finalAttrs: {
   pname = "osv-scanner";
   version = "2.5.1";
@@ -19,6 +18,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-5on5A933JvMfUJZjrMImNvNqGK6u9MsNxl425nv0ktU=";
 
+  # go.mod's `go` directive can outpace the Go version packaged in
+  # Nixpkgs; pin it to what's actually being built with instead.
+  prePatch = ''
+    sed -i -e 's/^go .*/go ${finalAttrs.passthru.go.version}/' go.mod
+  '';
+
   subPackages = [
     "cmd/osv-scanner"
   ];
