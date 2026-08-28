From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/82] links2: mark as broken
Date: Fri, 28 Aug 2026 17:11:07 +0000
Message-ID: <557451.patch.6d1f6ca228cd@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/6d1f6ca228cdde95ffbc4aa94109d4f62bcbdc43
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344163770

Code-golfing to do

    if (strchr(cast_const_char ud, POST_CHAR)) *strchr(cast_const_char ud, POST_CHAR) = 0;

means we can't workaround the failure with
-Wno-error=discarded-qualifiers like we did for every other package.

Also, upstream doesn't use any forge, so I'm not going to bother
patching this 🤷
---
 pkgs/by-name/li/links2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/links2/package.nix b/pkgs/by-name/li/links2/package.nix
index d63aab7bc04b..885bfb3c1158 100644
--- a/pkgs/by-name/li/links2/package.nix
+++ b/pkgs/by-name/li/links2/package.nix
@@ -76,5 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "links";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
+    broken = true;
   };
 })
