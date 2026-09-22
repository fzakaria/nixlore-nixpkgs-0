From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktx-tools: support darwin
Date: Tue, 22 Sep 2026 22:28:38 +0000
Message-ID: <566021.patch.3fe8f061ebee@nixpkgs.nixlore.dev>
In-Reply-To: <566021@nixpkgs.nixlore.dev>
References: <566021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566021/commits/3fe8f061ebee04f7a4b0e5a983301ba10fb1cbdf
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KTX-Software supports macOS upstream, and the package builds on darwin
without any changes. Tested on aarch64-darwin: the build succeeds, the
binaries link only against libktx and system libraries, and a texture
encoded with toktx passes ktx validate.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/kt/ktx-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kt/ktx-tools/package.nix b/pkgs/by-name/kt/ktx-tools/package.nix
index c312cc6071cf..b3bc46692173 100644
--- a/pkgs/by-name/kt/ktx-tools/package.nix
+++ b/pkgs/by-name/kt/ktx-tools/package.nix
@@ -61,6 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/KhronosGroup/KTX-Software";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bonsairobo ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
