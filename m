From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] croc: allow local networking in Darwin sandbox
Date: Sat, 12 Sep 2026 21:41:25 +0000
Message-ID: <562700.patch.ed9be804fbb2@nixpkgs.nixlore.dev>
In-Reply-To: <562700@nixpkgs.nixlore.dev>
References: <562700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562700/commits/ed9be804fbb2fdc919968c480f6da4b3ba27a377
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
