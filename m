From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djgpp: fix build by setting `-std=gnu89`
Date: Tue, 19 May 2026 03:36:48 +0000
Message-ID: <521799.patch.1da95fa46aaf@nixpkgs.nixlore.dev>
In-Reply-To: <521799@nixpkgs.nixlore.dev>
References: <521799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521799/commits/1da95fa46aaf7f1c42349ddde098cbe6085827af
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.7)
---
 pkgs/development/compilers/djgpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
index 20ab73d1e08c..b9d90dbfd49a 100644
--- a/pkgs/development/compilers/djgpp/default.nix
+++ b/pkgs/development/compilers/djgpp/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
     runHook postPatch
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
   nativeBuildInputs = [
     makeWrapper
   ];
