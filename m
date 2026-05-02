From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildkite-agent: remove passthru.updateScript, since gitUpdater does not account for vendorHash
Date: Sat, 02 May 2026 22:30:04 +0000
Message-ID: <515983.patch.c3424e2771d5@nixpkgs.nixlore.dev>
In-Reply-To: <515983@nixpkgs.nixlore.dev>
References: <515983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515983/commits/c3424e2771d5b8aa1cf2652d65abf0c187d1eb25
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example broken log: https://r.ryantm.com/log/buildkite-agent/2026-05-04.log
---
 pkgs/by-name/bu/buildkite-agent/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index 01ff6f6f439d..d99f0098fffe 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -59,9 +59,6 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests.smoke-test = nixosTests.buildkite-agents;
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-    };
   };
 
   meta = {
