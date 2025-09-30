From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/61] gopass: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:15 +0000
Message-ID: <447364.patch.1557189e93c8@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/1557189e93c847e74c0d4eb271cff5eed790ff68
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 5028d1096e32..c10aabed38aa 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -10,7 +10,6 @@
   xclip,
   wl-clipboard,
   passAlias ? false,
-  apple-sdk_14,
   nix-update-script,
   versionCheckHook,
 }:
@@ -36,11 +35,6 @@ buildGoModule (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    # For ScreenCaptureKit.h, see https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858327365
-    apple-sdk_14
-  ];
-
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass";
