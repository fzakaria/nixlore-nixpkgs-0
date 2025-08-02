From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode: fix missing `tree-sitter-htesyypn.node` module runtime error
Date: Sat, 02 Aug 2025 08:57:40 +0000
Message-ID: <430318.patch.0df28ec39fa7@nixpkgs.nixlore.dev>
In-Reply-To: <430318@nixpkgs.nixlore.dev>
References: <430318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430318/commits/0df28ec39fa7298e0fa03b17acd7573748f8e11f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `tree-sitter` to `buildInputs` to fix runtime error

```sh
ResolveMessage: Cannot find module '/$bunfs/root/../../../tree-sitter-
htesyypn.node' from '/$bunfs/root/opencode'
```

when command `/init` is executed when the project doesn't yet contain an
`AGENTS.md` file.

Closes #430293

(cherry picked from commit 0eb1203a178bc98fdf4385b6d58dea9904b12fea)
---
 pkgs/by-name/op/opencode/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 2a6a37040f33..b9893fc5f257 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -7,6 +7,7 @@
   models-dev,
   nix-update-script,
   testers,
+  tree-sitter,
   writableTmpDirAsHomeHook,
 }:
 
@@ -107,6 +108,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     outputHashMode = "recursive";
   };
 
+  buildInputs = [ tree-sitter ];
+
   nativeBuildInputs = [
     bun
     models-dev
