From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nono: add update script
Date: Wed, 15 Jul 2026 13:58:54 +0000
Message-ID: <542243.patch.815bae6aac95@nixpkgs.nixlore.dev>
In-Reply-To: <542243@nixpkgs.nixlore.dev>
References: <542243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542243/commits/815bae6aac952c9302081dbb20608e219567c1ab
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 271b2e56ae4c..79eef3783395 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -9,6 +9,7 @@
   dbus,
 
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -112,6 +113,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
   );
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Secure, kernel-enforced sandbox for AI agents, MCP and LLM workloads";
     homepage = "https://github.com/always-further/nono";
