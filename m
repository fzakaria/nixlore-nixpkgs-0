From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vamp-plugin-sdk: enable structuredAttrs
Date: Thu, 26 Nov 2026 17:17:30 +0000
Message-ID: <593725.patch.66dd479c2e6f@nixpkgs.nixlore.dev>
In-Reply-To: <593725@nixpkgs.nixlore.dev>
References: <593725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593725/commits/66dd479c2e6fa968859fd79460a4a6eac49f3c89
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vamp-plugin-sdk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vamp-plugin-sdk/package.nix b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
index 4c7fbd0517df..3c12100c4b88 100644
--- a/pkgs/by-name/va/vamp-plugin-sdk/package.nix
+++ b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
@@ -31,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     "AR:=$(AR)"
     "RANLIB:=$(RANLIB)"
   ]
-  ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-o test";
+  ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--old-file=test";
+
+  __structuredAttrs = true;
 
   meta = {
     description = "Audio processing plugin system for plugins that extract descriptive information from audio data";
