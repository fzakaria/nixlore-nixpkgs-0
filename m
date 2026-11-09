From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dufs: run tests serially
Date: Mon, 09 Nov 2026 21:59:12 +0000
Message-ID: <585725.patch.a90fd2d4511f@nixpkgs.nixlore.dev>
In-Reply-To: <585725@nixpkgs.nixlore.dev>
References: <585725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585725/commits/a90fd2d4511f5661065dd4fe8d79e9cb1781428a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fixtures pick a port by briefly listening on it, and a dufs
server spawned by a parallel test at that moment inherits the listener
until exec, so tests randomly connected to it instead of dufs and failed
with "connection refused".
---
 pkgs/by-name/du/dufs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index 2e9399e94d89..8c7b03b54d8d 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -30,6 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # The tests pick free ports in a racy way when run in parallel.
+  dontUseCargoParallelTests = true;
+
   preCheck = ''
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
