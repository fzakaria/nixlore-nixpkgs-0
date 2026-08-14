From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-mcp: 2.30.2 -> 2.33.0
Date: Fri, 14 Aug 2026 17:28:00 +0000
Message-ID: <552716.patch.bf6481830604@nixpkgs.nixlore.dev>
In-Reply-To: <552716@nixpkgs.nixlore.dev>
References: <552716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552716/commits/bf6481830604de1b2c85101c9ab63e2e9d2228db
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has moved from codeberg.org/goern/forgejo-mcp — now a read-only
mirror that will receive no further releases — to
https://git.b4mad.industries/agentic-forges/forgejo-mcp. Point src,
homepage and changelog at the new forge and update to the latest release,
which is only available there.

The new Forgejo instance has source-archive downloads disabled (the
archive endpoints return 404), so fetch via plain git (fetchgit) instead
of a tarball fetcher.

Changelog: https://git.b4mad.industries/agentic-forges/forgejo-mcp/src/tag/v2.33.0/CHANGELOG.md

Fixes #551750

Assisted-by: Claude Code (Claude Fable 5, claude-fable-5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
---
 pkgs/by-name/fo/forgejo-mcp/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
index 04397782b34e..311f81d349c1 100644
--- a/pkgs/by-name/fo/forgejo-mcp/package.nix
+++ b/pkgs/by-name/fo/forgejo-mcp/package.nix
@@ -1,23 +1,24 @@
 {
   lib,
   buildGoModule,
-  fetchFromCodeberg,
+  fetchgit,
   nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "forgejo-mcp";
-  version = "2.30.2";
+  version = "2.33.0";
 
-  src = fetchFromCodeberg {
-    owner = "goern";
-    repo = "forgejo-mcp";
+  # Plain git fetch: upstream's Forgejo instance has source-archive
+  # downloads disabled, so fetchFromForgejo (tarball-based) cannot be used.
+  src = fetchgit {
+    url = "https://git.b4mad.industries/agentic-forges/forgejo-mcp.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-czL2jfFalnbDzvtEAOLS82c+zuGpWgUrMFlu/vj1C8Q=";
+    hash = "sha256-yC2qBZLC0ArAwVULzFo5A7LlBRqLEhCZsFCW7o+7YSU=";
   };
 
-  vendorHash = "sha256-QDJRbF4mZzBv1vxvo1ZQJaUJayRHj1jMgjaRfAmLMik=";
+  vendorHash = "sha256-WoeTy80iC3j9LoekCF7f0yZ9GIQyl6Gx+KGvHABW7OM=";
 
   ldflags = [
     "-s"
@@ -35,9 +36,9 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Model Context Protocol (MCP) server for interacting with the Forgejo REST API";
-    longDescription = "This Model Context Protocol (MCP) server provides tools and resources for interacting with the Forgejo (specifically Codeberg.org) REST API";
-    homepage = "https://codeberg.org/goern/forgejo-mcp";
-    changelog = "https://codeberg.org/goern/forgejo-mcp/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
+    longDescription = "This Model Context Protocol (MCP) server provides tools and resources for interacting with the Forgejo REST API";
+    homepage = "https://git.b4mad.industries/agentic-forges/forgejo-mcp";
+    changelog = "https://git.b4mad.industries/agentic-forges/forgejo-mcp/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ malik ];
     mainProgram = "forgejo-mcp";
