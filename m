From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderizer: drop
Date: Fri, 04 Sep 2026 08:05:14 +0000
Message-ID: <559787.patch.fd4b48877167@nixpkgs.nixlore.dev>
In-Reply-To: <559787@nixpkgs.nixlore.dev>
References: <559787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559787/commits/fd4b4887716721add70187da728a147c0f89f7b2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo and pinned rev were deleted: https://github.com/gomatic/renderizer
---
 pkgs/by-name/re/renderizer/package.nix | 35 --------------------------
 1 file changed, 35 deletions(-)
 delete mode 100644 pkgs/by-name/re/renderizer/package.nix

diff --git a/pkgs/by-name/re/renderizer/package.nix b/pkgs/by-name/re/renderizer/package.nix
deleted file mode 100644
index 0ad83f61cca3..000000000000
--- a/pkgs/by-name/re/renderizer/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "renderizer";
-  version = "2.0.13";
-
-  src = fetchFromGitHub {
-    owner = "gomatic";
-    repo = "renderizer";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jl98LuEsGN40L9IfybJhLnbzoYP/XpwFVQnjrlmDL9A=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-    "-X main.commitHash=${finalAttrs.src.rev}"
-    "-X main.date=19700101T000000"
-  ];
-
-  vendorHash = null;
-
-  meta = {
-    description = "CLI to render Go template text files";
-    mainProgram = "renderizer";
-    inherit (finalAttrs.src.meta) homepage;
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-  };
-})
