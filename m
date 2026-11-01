From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] acme-dns: fix checkPhase failure on darwin, unbreak
Date: Sun, 01 Nov 2026 21:41:23 +0000
Message-ID: <581955.patch.4f9ed0d5c4f9@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955/commits/4f9ed0d5c4f9529ee4cc81393d8a8206ac7ecb73
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses libredirect to allow access to iana-etc's /etc/protocols, which
was originally failing tests on Darwin systems with sandbox = true.
---
 pkgs/by-name/ac/acme-dns/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
index 52531d21e63e..144e7c566a88 100644
--- a/pkgs/by-name/ac/acme-dns/package.nix
+++ b/pkgs/by-name/ac/acme-dns/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  iana-etc,
+  libredirect,
   nixosTests,
   stdenv,
 }:
@@ -24,8 +26,16 @@ buildGoModule (finalAttrs: {
     substituteInPlace $out/lib/systemd/system/acme-dns.service --replace-fail "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
   '';
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
+
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+  '';
+
   passthru.tests = { inherit (nixosTests) acme-dns; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Limited DNS server to handle ACME DNS challenges easily and securely";
     homepage = "https://github.com/acme-dns/acme-dns";
@@ -33,7 +43,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilylange ];
     mainProgram = "acme-dns";
-    # Tests time out on darwin.
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
