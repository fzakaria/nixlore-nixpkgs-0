From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-node-cert-exporter: 1.1.7-unstable-2024-12-26 -> 1.1.7-unstable-2025-03-10
Date: Mon, 29 Dec 2025 21:37:43 +0000
Message-ID: <475158.patch.120c92437e09@nixpkgs.nixlore.dev>
In-Reply-To: <475158@nixpkgs.nixlore.dev>
References: <475158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475158/commits/120c92437e091ebc70641d58393a409e3feb4c0e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../prometheus-node-cert-exporter/package.nix | 37 ++++++++++++++-----
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
index ca7579e02db0..888089dce35a 100644
--- a/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-node-cert-exporter/package.nix
@@ -1,32 +1,51 @@
 {
   lib,
-  buildGoModule,
   fetchFromGitHub,
+
+  go,
+  buildGoModule,
+
+  versionCheckHook,
+  nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "node-cert-exporter";
-  version = "1.1.7-unstable-2024-12-26";
+  version = "1.1.7-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "amimof";
     repo = "node-cert-exporter";
-    rev = "v1.1.7";
-    sha256 = "sha256-VYJPgNVsfEs/zh/SEdOrFn0FK6S+hNFGDhonj2syutQ=";
+    rev = "eef1b8207b5fdb4d6690fcfa543caf823cff0754";
+    hash = "sha256-/z2wQmcCEsPKEMKj7OunD0e+9OvXv6NV6Bn8myW6HLk=";
   };
 
-  vendorHash = "sha256-31MHX3YntogvoJmbOytl0rXS6qtdBSBJe8ejKyu6gqM=";
-
   # Required otherwise we get a few:
   # vendor/github.com/golang/glog/internal/logsink/logsink.go:129:41:
   # predeclared any requires go1.18 or later (-lang was set to go1.16; check go.mod)
   patches = [ ./gomod.patch ];
 
+  vendorHash = "sha256-Y/JgjWb2eFe4aCTU/v05rB5xH9TgZgZt2WITalj1nwc=";
+
+  ldflags = [
+    "-s"
+    "-X main.VERSION=${finalAttrs.version}"
+    "-X main.COMMIT=${finalAttrs.src.rev}"
+    "-X main.BRANCH=master"
+    "-X main.GOVERSION=${go.version}"
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Prometheus exporter for SSL certificate";
-    mainProgram = "node-cert-exporter";
     homepage = "https://github.com/amimof/node-cert-exporter";
     license = lib.licenses.asl20;
+    mainProgram = "node-cert-exporter";
     maintainers = with lib.maintainers; [ ibizaman ];
   };
-}
+})
