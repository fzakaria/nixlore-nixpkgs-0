From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: fix tests on darwin
Date: Sun, 29 Nov 2026 16:59:25 +0000
Message-ID: <595124.patch.5c99efd2ea71@nixpkgs.nixlore.dev>
In-Reply-To: <595124@nixpkgs.nixlore.dev>
References: <595124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595124/commits/5c99efd2ea717fff44f4a4c58c18a42b25b681f1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 67f854382959..ebaebbf95dda 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  cacert,
   fetchFromGitHub,
   fetchpatch,
   installShellFiles,
@@ -32,12 +33,21 @@ buildGoModule (finalAttrs: {
       url = "https://github.com/coredns/coredns/commit/d6cd28412bcb2783e84e28c7dab4596769874ca4.patch";
       hash = "sha256-ZvFZu3Fl3dwbX4ZVv0zz7/L5/0Sh7vHE/OcwyUPm3q4=";
     })
+    # https://github.com/coredns/coredns/pull/8701
+    # Merged upstream, remove when updating to the release after 1.15.0.
+    (fetchpatch {
+      name = "skip-unavailable-secondary-loopback.patch";
+      url = "https://github.com/coredns/coredns/commit/64e35cb33a9ba261e20bd1b03fa7df9bd17d57e5.patch";
+      hash = "sha256-X4nrbJ9UTj5nP6sOu/HSSI9V0YYKcLJCniH0qqXU8Ko=";
+    })
   ];
 
   inherit vendorHash;
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ cacert ];
+
   outputs = [
     "out"
     "man"
@@ -136,6 +146,16 @@ buildGoModule (finalAttrs: {
     sed -E -i 's/\blo\b/lo0/' plugin/bind/setup_test.go
   '';
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Prevent hashicorp/go-rootcerts from invoking /usr/bin/security in the Darwin sandbox.
+    export NOMAD_CACERT="$NIX_SSL_CERT_FILE"
+  '';
+
+  # The Darwin sandbox rejects UDP sendmsg from QUIC clients bound to [::] to 127.0.0.1 with EPERM.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=^TestServer(HTTPS3MaxConnections|QUIC_?ServeQUIC)"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   postInstall = ''
