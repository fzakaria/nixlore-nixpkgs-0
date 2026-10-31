From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] croc: allow local networking in Darwin sandbox
Date: Sat, 31 Oct 2026 14:49:38 +0000
Message-ID: <581426.patch.3b22dfa74584@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/3b22dfa7458403be9ea9fe1fc0484ec5d1ea8c99
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed9be804fbb2fdc919968c480f6da4b3ba27a377)
---
 pkgs/by-name/cr/croc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index d77d428d0f41..10d9ba89b232 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -24,6 +24,10 @@ buildGo127Module (finalAttrs: {
 
   subPackages = [ "." ];
 
+  # The root package's interrupt tests start a local relay, which needs to bind
+  # a port inside the Darwin sandbox.
+  __darwinAllowLocalNetworking = true;
+
   nativeBuildInputs = [
     installShellFiles
   ];
