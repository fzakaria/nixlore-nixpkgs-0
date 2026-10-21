From: "Adam Curtis" <adam.curtis.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amtterm: support Darwin
Date: Wed, 21 Oct 2026 13:13:55 +0000
Message-ID: <576828.patch.8b1e8ad356ec@nixpkgs.nixlore.dev>
In-Reply-To: <576828@nixpkgs.nixlore.dev>
References: <576828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576828/commits/8b1e8ad356ec18d6f1cda33b56963bafc212effb
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/am/amtterm/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amtterm/package.nix b/pkgs/by-name/am/amtterm/package.nix
index ff139d6161e6..8801261e714b 100644
--- a/pkgs/by-name/am/amtterm/package.nix
+++ b/pkgs/by-name/am/amtterm/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/kraxel/amtterm";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ kallisti-dev ];
-    platforms = lib.platforms.linux;
+    # gamt uses GTK's X11 backend; nixpkgs' gtk3 uses Quartz on Darwin.
+    platforms = lib.platforms.linux ++ lib.optionals (!withGamt) lib.platforms.darwin;
   };
 })
