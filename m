From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-netlogd: drop redundant systemd dependency
Date: Sat, 03 Oct 2026 12:29:34 +0000
Message-ID: <569782.patch.0e5783c9b76b@nixpkgs.nixlore.dev>
In-Reply-To: <569782@nixpkgs.nixlore.dev>
References: <569782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569782/commits/0e5783c9b76b702d7777efb6b4bac26690b3eb3d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package already builds against systemdLibs; it only kept the full
systemd around to read meta.platforms, which pulls the whole systemd
closure for no reason.
---
 pkgs/by-name/sy/systemd-netlogd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-netlogd/package.nix b/pkgs/by-name/sy/systemd-netlogd/package.nix
index 4f54345f0d52..a95fc5b90861 100644
--- a/pkgs/by-name/sy/systemd-netlogd/package.nix
+++ b/pkgs/by-name/sy/systemd-netlogd/package.nix
@@ -11,7 +11,6 @@
   pkg-config,
   pkgsCross,
   sphinx,
-  systemd,
   systemdLibs,
   testers,
   opensslSupport ? true,
@@ -88,6 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "systemd-netlogd";
-    inherit (systemd.meta) platforms;
+    inherit (systemdLibs.meta) platforms;
   };
 })
