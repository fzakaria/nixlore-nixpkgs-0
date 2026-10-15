From: "Tiago Dinis" <tiagodinis33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: preserve $ORIGIN in Linux engine RUNPATH
Date: Thu, 15 Oct 2026 14:15:58 +0000
Message-ID: <574475.patch.b3d41f917a2c@nixpkgs.nixlore.dev>
In-Reply-To: <574475@nixpkgs.nixlore.dev>
References: <574475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574475/commits/b3d41f917a2cf596957fdf46445fcc2006d61a40
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 .../compilers/flutter/artifacts/prepare-artifacts.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
index 64eb4072d24e..32931d4ac5a9 100644
--- a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
@@ -12,6 +12,8 @@
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
+  autoPatchelfFlags = [ "--preserve-origin" ];
+
   installPhase = ''
     runHook preInstall
 
