From: "Thomas BESSOU" <thomas.bessou@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: allow easily overriding manifest
Date: Fri, 24 Jul 2026 22:55:34 +0000
Message-ID: <545424.patch.eb60e6ac5bcd@nixpkgs.nixlore.dev>
In-Reply-To: <545424@nixpkgs.nixlore.dev>
References: <545424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545424/commits/eb60e6ac5bcd424c51d0c2e878e29c354615fd44
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 4eba181c8c9c..29f758124ead 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -16,11 +16,11 @@
   socat,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  manifest ? lib.importJSON ./manifest.json,
 }:
 let
   stdenv = stdenvNoCC;
   baseUrl = "https://downloads.claude.ai/claude-code-releases";
-  manifest = lib.importJSON ./manifest.json;
   platformKey = "${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}";
   platformManifestEntry = manifest.platforms.${platformKey};
 in
