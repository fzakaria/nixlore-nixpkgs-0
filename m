From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemini-cli-bin: deprecate, schedule removal
Date: Tue, 02 Jun 2026 09:25:21 +0000
Message-ID: <527065.patch.8f8c07d24547@nixpkgs.nixlore.dev>
In-Reply-To: <527065@nixpkgs.nixlore.dev>
References: <527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527065/commits/8f8c07d2454720650caebd3ded0cb6bc7c7d4eec
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source-built `gemini-cli` now uses the bundled build, avoiding the previous closure size issue while being easier to maintain than patching hashed bundle chunks.

Users can migrate to `gemini-cli` or `antigravity-cli`.
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index d2bcfa5291aa..ad119644f36a 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -97,6 +97,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "gemini";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    problems.removal.message = "gemini-cli-bin is deprecated and will be removed in a future release. Use gemini-cli or antigravity-cli instead.";
     priority = 10;
   };
 })
