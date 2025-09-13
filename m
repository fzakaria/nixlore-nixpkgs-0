From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mold: unmark broken on Darwin
Date: Sat, 13 Sep 2025 05:27:53 +0000
Message-ID: <442554.patch.1e05afe68218@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554/commits/1e05afe682189faa98b70c07b0215939338363fe
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tbb_2022` no longer causes crashes.
---
 pkgs/by-name/mo/mold/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/mold/package.nix b/pkgs/by-name/mo/mold/package.nix
index 9a74b99d55a4..ebba33550537 100644
--- a/pkgs/by-name/mo/mold/package.nix
+++ b/pkgs/by-name/mo/mold/package.nix
@@ -127,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/rui314/mold/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "mold";
     maintainers = with lib.maintainers; [ azahi ];
   };
