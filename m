From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libfilezilla: unbreak on darwin
Date: Thu, 29 Oct 2026 10:16:29 +0000
Message-ID: <580451.patch.3dd8c8d3d8e4@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/3dd8c8d3d8e4559bcc7dce1613b1e6a156f3e424
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked broken in #420458 after Hydra failures on 0.49.0 (the build logs
are no longer available). 0.57.0 and 0.58.0 both build fine on
aarch64-darwin now, and so does the dependent fzssh.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libfilezilla/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index 27e96d3b684a..bf6e24388f2f 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -48,6 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
       pSub
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
