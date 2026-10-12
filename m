From: "Iskander" <37081728+iskanred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubridge: mark as Linux-only
Date: Mon, 12 Oct 2026 20:13:38 +0000
Message-ID: <573346.patch.1bdc7f175fc9@nixpkgs.nixlore.dev>
In-Reply-To: <573346@nixpkgs.nixlore.dev>
References: <573346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573346/commits/1bdc7f175fc9152ace819d7154e1930719568495
X-GitHub-Login: iskanred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped macOS and Windows support in version 1.2.0. Restrict
meta.platforms to Linux so nixpkgs no longer advertises an unsupported
Darwin build.

https://github.com/GNS3/ubridge/releases/tag/v1.2.0

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ub/ubridge/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index a367165f4654..2a946111363c 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       anthonyroussel
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux;
   };
 })
