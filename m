From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] oidentd: fix meta.platforms
Date: Mon, 27 Oct 2025 08:27:27 +0000
Message-ID: <456126.patch.221494066aa8@nixpkgs.nixlore.dev>
In-Reply-To: <456126@nixpkgs.nixlore.dev>
References: <456126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456126/commits/221494066aa866e771f09da6104223cf56274c0a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidentd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oi/oidentd/package.nix b/pkgs/by-name/oi/oidentd/package.nix
index 554e8e90826a..5e394288217a 100644
--- a/pkgs/by-name/oi/oidentd/package.nix
+++ b/pkgs/by-name/oi/oidentd/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://oidentd.janikrabe.com/";
     changelog = "https://github.com/janikrabe/oidentd/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd;
     maintainers = with lib.maintainers; [ h7x4 ];
   };
 })
