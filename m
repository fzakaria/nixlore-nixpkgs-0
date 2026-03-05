From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aider-chat: backport PermissionDeniedError exception fix
Date: Thu, 05 Mar 2026 23:17:06 +0000
Message-ID: <497015.patch.fe52420740ea@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015/commits/fe52420740eae3ab4afa540c0c0c0aef849e73c8
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index da4a760ab294..2d314a108d31 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -165,6 +165,13 @@ let
         url = "https://github.com/Aider-AI/aider/commit/7201abc56539ae8ee2bf4ea0926f584c9ec5558c.patch";
         hash = "sha256-bjL9nbEQGGNkFczm1hDOMP3b48eRJk17zcivXjOdVnw=";
       })
+
+      # https://github.com/Aider-AI/aider/commit/38716cc5a2621499c50454aa77ee379aa2b0c590
+      (fetchpatch {
+        name = "add-permission-denied-error-to-litellm-exceptions.patch";
+        url = "https://github.com/Aider-AI/aider/commit/38716cc5a2621499c50454aa77ee379aa2b0c590.patch";
+        hash = "sha256-uDIUHbauAmzCfaqx6aswnkUHcmgJi4X2OdMPyn4NeYU=";
+      })
     ];
 
     disabledTestPaths = [
