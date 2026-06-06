From: "Gabriel Soldani" <gabriel@gabrielsoldani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: don't strip upstream binaries on darwin
Date: Sat, 06 Jun 2026 18:34:25 +0000
Message-ID: <528893.patch.ff36900ebeeb@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893/commits/ff36900ebeebee157762ef16afe72aa3f3bd140d
X-GitHub-Login: gabrielsoldani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
