From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: use only the system CA store
Date: Wed, 21 Oct 2026 08:08:33 +0000
Message-ID: <576735.patch.98bca2b5be25@nixpkgs.nixlore.dev>
In-Reply-To: <576735@nixpkgs.nixlore.dev>
References: <576735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576735/commits/98bca2b5be256ebd2489df073e794b558483ae20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caddy imports golang.org/x/crypto/x509roots/fallback in
cmd/x509rootsfallback.go. That bundle contains the eMudhra emSign roots,
including emSign ECC Root CA - G3. Go uses it when no system roots load,
for example in a container without /etc/ssl. It does not get cacert
updates.

Remove the import, so that TLS uses only the system CA store. Also do
this for caddy.withPlugins, where caddy is in the vendor directory.

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit 43a7ae3f9e374f1fde09022c81d4fb1326a67f60)
---
 pkgs/by-name/ca/caddy/package.nix | 6 ++++++
 pkgs/by-name/ca/caddy/plugins.nix | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 23e44398b09f..a85c81b2cede 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -49,6 +49,12 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [ "-skip=^TestReverseProxySNIPlaceHolder$" ];
 
+  # Use only the system CA store. The embedded fallback bundle does not get cacert updates.
+  # goModules does not run postConfigure, so vendorHash stays the same.
+  postConfigure = ''
+    rm cmd/x509rootsfallback.go
+  '';
+
   postInstall = ''
     install -Dm644 ${finalAttrs.passthru.dist}/init/caddy.service ${finalAttrs.passthru.dist}/init/caddy-api.service -t $out/lib/systemd/system
 
diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index 2dfb72c98028..9813bd6b48e0 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -52,6 +52,10 @@ caddy.overrideAttrs (
     vendorHash = null;
     subPackages = [ "." ];
 
+    postConfigure = ''
+      rm vendor/github.com/caddyserver/caddy/v2/cmd/x509rootsfallback.go
+    '';
+
     src = stdenv.mkDerivation {
       pname = "caddy-src-with-plugins-${pluginsHash}";
       version = finalAttrs.version;
