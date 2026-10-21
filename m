From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 1.2.0 -> 2.1.1
Date: Wed, 21 Oct 2026 16:03:13 +0000
Message-ID: <576900.patch.5cad4edf4ea3@nixpkgs.nixlore.dev>
In-Reply-To: <576900@nixpkgs.nixlore.dev>
References: <576900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576900/commits/5cad4edf4ea35656fbab554d9fdd4198177a25c9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index bbce9e64b220..9cf6b79acdbe 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -2,32 +2,40 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "1.2.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BEQCVxCfSnbGpPTjyK+Cxbi+9uPw3mNLQFEvId3nRAA=";
+    hash = "sha256-tONckClFMZxq84h+brFiznN3V3yf4EJW7ry4XZxJSqI=";
   };
 
-  vendorHash = "sha256-pEDEZNmXPF2ZnyQfJVFe+M3QPoQHeKaqQ7LwvYD6JbM=";
+  vendorHash = "sha256-vmXj/ocSBi3BzCvYt1hjMAnObZtDPkkiKZ6LW0MqDfI=";
+
+  subPackages = [ "cmd/mcp-grafana" ];
+
+  env.CGO_ENABLED = "0";
 
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/grafana/mcp-grafana/v2.version=${finalAttrs.version}"
   ];
 
-  postInstall = ''
-    rm $out/bin/jsonschema
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "MCP server for Grafana";
     homepage = "https://github.com/grafana/mcp-grafana";
