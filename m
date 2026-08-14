From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aks-mcp-server: fix Darwin support
Date: Fri, 14 Aug 2026 14:00:16 +0000
Message-ID: <552659.patch.df4bd2f479a4@nixpkgs.nixlore.dev>
In-Reply-To: <552659@nixpkgs.nixlore.dev>
References: <552659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552659/commits/df4bd2f479a465cde9c20db2cf693131c93b6c2f
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses the withoutebpf build tag, but a test invokes a
nested Go build without inheriting it. Add the tag to GOFLAGS during
checks so the nested build excludes unsupported eBPF code on Darwin.

Assisted-by: OpenAI Codex (GPT-5)
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/ak/aks-mcp-server/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
index 3d27238a9789..6e9bbf3904dc 100644
--- a/pkgs/by-name/ak/aks-mcp-server/package.nix
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -29,10 +29,9 @@ buildGoModule (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  # Disable CGO and set environment variables
   env.CGO_ENABLED = "0";
 
-  tags = [ "withoutebpf" ];
+  tags = lib.optionals stdenv.hostPlatform.isDarwin [ "withoutebpf" ];
 
   ldflags = [
     "-s"
@@ -49,9 +48,12 @@ buildGoModule (finalAttrs: {
     "-skip=TestClient"
   ];
 
-  postInstall = ''
-
+  # ebpf is a linux only feature
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export GOFLAGS="$GOFLAGS -tags=withoutebpf"
+  '';
 
+  postInstall = ''
     wrapProgram $out/bin/aks-mcp \
       --set-default AKS_MCP_COLLECT_TELEMETRY false \
       --prefix PATH : ${
@@ -73,7 +75,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Azure/aks-mcp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ priyaananthasankar ];
-    platforms = lib.platforms.unix; # Now supports both Linux and macOS with withoutebpf
+    platforms = lib.platforms.unix;
     mainProgram = "aks-mcp";
   };
 })
