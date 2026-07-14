From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] losslesscut: mark broken on darwin
Date: Tue, 14 Jul 2026 12:33:03 +0000
Message-ID: <541784.patch.6731ab868161@nixpkgs.nixlore.dev>
In-Reply-To: <541784@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784/commits/6731ab8681619682fbc5f9ac6d99fb800a7c1661
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index e742d2b45cac..1834dbf19909 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -189,6 +189,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://losslesscut.app/";
     changelog = "https://github.com/mifi/lossless-cut/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
+    # electron-builder needs `codesign` for ad-hoc signing on darwin
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       shelvacu
       ShamrockLee
