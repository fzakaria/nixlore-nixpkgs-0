From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: Do not mark darwin build as broken anymore
Date: Sat, 27 Jun 2026 11:07:34 +0000
Message-ID: <535997.patch.9eada5cf7b9d@nixpkgs.nixlore.dev>
In-Reply-To: <535997@nixpkgs.nixlore.dev>
References: <535997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535997/commits/9eada5cf7b9dcdf590561746da7fe1df02692efa
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authelia/web.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/au/authelia/web.nix b/pkgs/by-name/au/authelia/web.nix
index 0cb4a5747a5d..b2a4a5313508 100644
--- a/pkgs/by-name/au/authelia/web.nix
+++ b/pkgs/by-name/au/authelia/web.nix
@@ -62,8 +62,4 @@ stdenv.mkDerivation (finalAttrs: {
 
     runHook postInstall
   '';
-
-  # (node:24500) Warning: File descriptor 19 closed but not opened in unmanaged mode
-  # (node:24500) Warning: File descriptor 19 opened in unmanaged mode twice
-  meta.broken = stdenv.hostPlatform.isDarwin;
 })
