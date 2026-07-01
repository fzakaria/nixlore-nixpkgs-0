From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 1.20.3 -> 2.1.0
Date: Wed, 01 Jul 2026 18:19:52 +0000
Message-ID: <537525.patch.545e6f896ca2@nixpkgs.nixlore.dev>
In-Reply-To: <537525@nixpkgs.nixlore.dev>
References: <537525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537525/commits/545e6f896ca2f8c772be6a57ae8f22b51693b169
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/pyroscope/releases/tag/v2.1.0

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/py/pyroscope/package.nix | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 674e9ec87649..fab0564bc098 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -1,25 +1,23 @@
 {
-  stdenv,
   buildGoModule,
   lib,
   fetchFromGitHub,
   versionCheckHook,
-  installShellFiles,
   nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "1.20.3";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pyroscope";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IZA6xaZgjcS/3QBsz2L12QEBeCzRFAv+Qpag+O4aOVI=";
+    hash = "sha256-7bY3qmN05m/OxFyDxdwlxsvYrwzhdbkX0XhGqOzCZSA=";
   };
 
-  vendorHash = "sha256-hy/MM/VOy182MM+Fd+PDVivHwduG2zkBUOWqOnFtWRI=";
+  vendorHash = "sha256-UGWfrnpTgzR09T5jDL24d/Bs8+HBWi4g1YzZyy7ULWY=";
   proxyVendor = true;
 
   subPackages = [
@@ -28,10 +26,10 @@ buildGoModule (finalAttrs: {
   ];
 
   ldflags = [
-    "-X=github.com/grafana/pyroscope/pkg/util/build.Branch=${finalAttrs.src.rev}"
-    "-X=github.com/grafana/pyroscope/pkg/util/build.Version=${finalAttrs.version}"
-    "-X=github.com/grafana/pyroscope/pkg/util/build.Revision=${finalAttrs.src.rev}"
-    "-X=github.com/grafana/pyroscope/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
+    "-X=github.com/grafana/pyroscope/v2/pkg/util/build.Branch=${finalAttrs.src.rev}"
+    "-X=github.com/grafana/pyroscope/v2/pkg/util/build.Version=${finalAttrs.version}"
+    "-X=github.com/grafana/pyroscope/v2/pkg/util/build.Revision=${finalAttrs.src.rev}"
+    "-X=github.com/grafana/pyroscope/v2/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
   ];
 
   # We're overriding the version in 'ldFlags', so we should check that the
@@ -40,14 +38,6 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
 
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd pyroscope \
-      --bash <($out/bin/pyroscope completion bash) \
-      --fish <($out/bin/pyroscope completion fish) \
-      --zsh <($out/bin/pyroscope completion zsh)
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
