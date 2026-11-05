From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gickup: drop
Date: Thu, 05 Nov 2026 19:22:33 +0000
Message-ID: <583752.patch.c9ac27bfb5a6@nixpkgs.nixlore.dev>
In-Reply-To: <583752@nixpkgs.nixlore.dev>
References: <583752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583752/commits/c9ac27bfb5a6ddcb36d7cb6b6f8072a3bfe3e137
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing package as I will no longer maintain and it would become unmaintained
---
 pkgs/by-name/gi/gickup/package.nix | 33 ------------------------------
 1 file changed, 33 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gickup/package.nix

diff --git a/pkgs/by-name/gi/gickup/package.nix b/pkgs/by-name/gi/gickup/package.nix
deleted file mode 100644
index f68b4695e941..000000000000
--- a/pkgs/by-name/gi/gickup/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gickup";
-  version = "0.10.45";
-
-  src = fetchFromGitHub {
-    owner = "cooperspencer";
-    repo = "gickup";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-oVvL5BZYZZCfkGK9ABcppbddKuzykZv1OtBvKElaStI=";
-  };
-
-  vendorHash = "sha256-2SwjvITyo6z34MZ7gSbSQ1PeW0aO4MRi2DzYgqGcOvk=";
-
-  ldflags = [ "-X main.version=${finalAttrs.version}" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Tool to backup repositories";
-    homepage = "https://github.com/cooperspencer/gickup";
-    changelog = "https://github.com/cooperspencer/gickup/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ adamcstephens ];
-    mainProgram = "gickup";
-    license = lib.licenses.asl20;
-  };
-})
