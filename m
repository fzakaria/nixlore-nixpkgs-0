From: "Matthias Berndt" <matthias.berndt@ttmzero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 1.2.0 -> 2.0.2
Date: Wed, 14 Oct 2026 13:57:38 +0000
Message-ID: <574017.patch.175c760e842b@nixpkgs.nixlore.dev>
In-Reply-To: <574017@nixpkgs.nixlore.dev>
References: <574017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574017/commits/175c760e842b7d4eda2cca134c43786fe5a4da00
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grafana/mcp-grafana/releases/tag/v2.0.2

- set the version via ldflags, as upstream's goreleaser config does
- remove the internal openapi linter binary that is now built as well
- add versionCheckHook

Assisted-by: Claude Code (claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/mc/mcp-grafana/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index bbce9e64b220..c6e7ce8f6745 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -2,30 +2,35 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "1.2.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BEQCVxCfSnbGpPTjyK+Cxbi+9uPw3mNLQFEvId3nRAA=";
+    hash = "sha256-e05lKLThUsg9+IWr47GfX0Pf1cjE9tE6Nk6gcsfrSkY=";
   };
 
-  vendorHash = "sha256-pEDEZNmXPF2ZnyQfJVFe+M3QPoQHeKaqQ7LwvYD6JbM=";
+  vendorHash = "sha256-V3BA9sOYuiT4BYf/iJ5GSdCGEbPmuDo2fVFfLss2Gko=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/grafana/mcp-grafana/v2.version=${finalAttrs.version}"
   ];
 
   postInstall = ''
-    rm $out/bin/jsonschema
+    rm $out/bin/{jsonschema,openapi}
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
