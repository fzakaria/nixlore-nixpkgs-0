From: "Callie Cameron" <callie@calliecameron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: add nix-prefetch-docker as a runtime dependency
Date: Mon, 18 May 2026 15:04:30 +0000
Message-ID: <521612.patch.0e34addb436c@nixpkgs.nixlore.dev>
In-Reply-To: <521612@nixpkgs.nixlore.dev>
References: <521612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521612/commits/0e34addb436c433e5b0912366a042cca51dafa12
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for 'npins add container' to work.
---
 pkgs/by-name/np/npins/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index 0d04604c35cf..1337438243a0 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -6,12 +6,14 @@
 
   # runtime dependencies
   nix-prefetch-git,
+  nix-prefetch-docker,
   git, # for git ls-remote
 }:
 
 let
   runtimePath = lib.makeBinPath [
     nix-prefetch-git
+    nix-prefetch-docker
     git
   ];
 in
