From: "Gabriel Soldani" <gabriel@gabrielsoldani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: don't strip upstream binaries on darwin
Date: Thu, 09 Jul 2026 04:10:36 +0000
Message-ID: <539817.patch.b126c5241dad@nixpkgs.nixlore.dev>
In-Reply-To: <539817@nixpkgs.nixlore.dev>
References: <539817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539817/commits/b126c5241dad85da7c124c2ec5a500d4f4c4239d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff36900ebeebee157762ef16afe72aa3f3bd140d)
---
 .../networking/instant-messengers/discord/darwin.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
index 649dd753d9ff..c440becd5da4 100644
--- a/pkgs/applications/networking/instant-messengers/discord/darwin.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
@@ -107,6 +107,7 @@ stdenv.mkDerivation {
   sourceRoot = ".";
 
   dontUnpack = true;
+  dontStrip = true;
 
   installPhase = ''
     runHook preInstall
