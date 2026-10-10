From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex-acp: disable checks on Darwin
Date: Sat, 10 Oct 2026 20:50:21 +0000
Message-ID: <572596.patch.aa38c2093ca9@nixpkgs.nixlore.dev>
In-Reply-To: <572596@nixpkgs.nixlore.dev>
References: <572596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572596/commits/aa38c2093ca9f18450d3d3d0adb82eab3bbee12d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-acp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 3c4a68e100c8..d49d6850a357 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   nix-update-script,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -38,7 +39,8 @@ buildNpmPackage (finalAttrs: {
       --set-default CODEX_PATH ${lib.getExe codex}
   '';
 
-  doCheck = true;
+  # Codex's managed preferences sync fails in the Darwin sandbox.
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   checkPhase = ''
     runHook preCheck
