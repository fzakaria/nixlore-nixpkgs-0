From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gogcli: fix build metadata linker paths
Date: Fri, 14 Aug 2026 16:45:45 +0000
Message-ID: <552706.patch.e2fdd5686495@nixpkgs.nixlore.dev>
In-Reply-To: <552706@nixpkgs.nixlore.dev>
References: <552706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552706/commits/e2fdd56864951db0cdecf79f1e68d17fb6a82d54
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the Go linker targets after the upstream module-path migration, and strengthen the version test so missing linker-injected metadata cannot pass silently.

Assisted-by: pi (openai-codex/gpt-5.6-sol)
---
 pkgs/by-name/go/gogcli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 6f157fb88ec5..259ee3daafca 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -23,15 +23,15 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/steipete/gogcli/internal/cmd.version=v${finalAttrs.version}"
-    "-X github.com/steipete/gogcli/internal/cmd.commit=${finalAttrs.src.rev}"
-    "-X github.com/steipete/gogcli/internal/cmd.date=1970-01-01T00:00:00Z"
+    "-X github.com/openclaw/gogcli/internal/cmd.version=v${finalAttrs.version}"
+    "-X github.com/openclaw/gogcli/internal/cmd.commit=${finalAttrs.src.rev}"
+    "-X github.com/openclaw/gogcli/internal/cmd.date=1970-01-01T00:00:00Z"
   ];
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "gog --version";
-    version = "v${finalAttrs.version}";
+    version = "v${finalAttrs.version} (${finalAttrs.src.rev} 1970-01-01T00:00:00Z)";
   };
 
   meta = {
