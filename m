From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vengi-tools: mark broken on linux
Date: Thu, 26 Feb 2026 13:14:25 +0000
Message-ID: <494363.patch.a11eea774f42@nixpkgs.nixlore.dev>
In-Reply-To: <494363@nixpkgs.nixlore.dev>
References: <494363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494363/commits/a11eea774f42e3d0bba1b6abb50dce0882f22100
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vengi-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vengi-tools/package.nix b/pkgs/by-name/ve/vengi-tools/package.nix
index 476e0330e315..2484bdf1e39d 100644
--- a/pkgs/by-name/ve/vengi-tools/package.nix
+++ b/pkgs/by-name/ve/vengi-tools/package.nix
@@ -132,5 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
+    # Segfaults when building shaders
+    broken = stdenv.isLinux;
   };
 })
