From: "German Lashevich" <german.lashevich@trivago.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runners: drop node20 from nodeRuntimes
Date: Thu, 08 Oct 2026 10:13:51 +0000
Message-ID: <571672.patch.18e0f6c3d456@nixpkgs.nixlore.dev>
In-Reply-To: <571672@nixpkgs.nixlore.dev>
References: <571672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571672/commits/18e0f6c3d45650d60ee4ab10fdddaa851f13fcb4
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The github-runner package on master accepts only "node24" in
nodeRuntimes: Node.js 20 reached EOL and nodejs_20 was removed
(#541445), and package.nix asserts that every entry is "node24".
---
 .../services/continuous-integration/github-runner/options.nix    | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index b96513baddc0..47464c318807 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -460,7 +460,6 @@
               type =
                 with lib.types;
                 nonEmptyListOf (enum [
-                  "node20"
                   "node24"
                 ]);
               default = [
