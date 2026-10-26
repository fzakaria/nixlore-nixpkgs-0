From: "nuclearcanopy" <git_l7a153rj3z@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: set meta.mainProgram
Date: Mon, 26 Oct 2026 22:25:49 +0000
Message-ID: <579413.patch.6d22965f09c4@nixpkgs.nixlore.dev>
In-Reply-To: <579413@nixpkgs.nixlore.dev>
References: <579413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579413/commits/6d22965f09c43ac5e8ae4af9cb5e02046262cf42
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getExe/nix run warn without this; the package installs a usbguard CLI
matching the package name (confirmed via nixos/tests/usbguard.nix).

Assisted-by: Claude Code, claude-sonnet-5
---
 pkgs/by-name/us/usbguard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 2a9dea3f724c..1c064adadb46 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -91,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.tnias ];
+    mainProgram = "usbguard";
   };
 })
