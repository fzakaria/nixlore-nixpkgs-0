From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: fix build for aarch64
Date: Tue, 07 Oct 2025 14:29:50 +0000
Message-ID: <449522.patch.21c9220e76e4@nixpkgs.nixlore.dev>
In-Reply-To: <449522@nixpkgs.nixlore.dev>
References: <449522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449522/commits/21c9220e76e48552aedd9c338c536f2f1c6ea607
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index c47115de90a6..ab300c74c546 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -233,6 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
       $ETN 'test_recipe_browser_webengine'
 
       ${lib.optionalString stdenv.hostPlatform.isAarch64 "$ETN 'test_piper'"} # https://github.com/microsoft/onnxruntime/issues/10038
+      ${lib.optionalString stdenv.hostPlatform.isAarch64 "$ETN 'test_plugins'"} # loading onnxruntime on aarch64 tries to access /sys
       ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
     )
 
