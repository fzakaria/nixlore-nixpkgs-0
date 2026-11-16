From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-validate: fix hang with Go 1.27 encoding/json
Date: Mon, 16 Nov 2026 22:12:32 +0000
Message-ID: <589201.patch.6dae7a39aa51@nixpkgs.nixlore.dev>
In-Reply-To: <589201@nixpkgs.nixlore.dev>
References: <589201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589201/commits/6dae7a39aa516bcb1b5ed619cdd69b493d57baec
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Hydra builds: https://hydra.nixos.org/build/352610681

There is no newer version of kubectl-validate, so patch the brokenness.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 pkgs/by-name/ku/kubectl-validate/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ku/kubectl-validate/package.nix b/pkgs/by-name/ku/kubectl-validate/package.nix
index 25209129c5d2..4ff348078f87 100644
--- a/pkgs/by-name/ku/kubectl-validate/package.nix
+++ b/pkgs/by-name/ku/kubectl-validate/package.nix
@@ -20,6 +20,17 @@ buildGoModule {
 
   vendorHash = null;
 
+  # kube-openapi's vendored go-json-experiment makes errors.Is walk long error
+  # chains exponentially (SemanticError.Is recurses despite also having Unwrap),
+  # hanging Go 1.27's json/v2-backed encoding/json on cyclic CRD schemas.
+  postPatch = ''
+    substituteInPlace \
+      vendor/k8s.io/kube-openapi/pkg/internal/third_party/go-json-experiment/json/errors.go \
+      --replace-fail \
+      'return e == target || target == Error || errors.Is(e.Err, target)' \
+      'return e == target || target == Error'
+  '';
+
   # Disable the download tool.
   # Disable network based tests.
   preBuild = ''
