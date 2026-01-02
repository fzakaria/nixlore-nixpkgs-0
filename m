From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlterm: mark as broken for Darwin
Date: Fri, 02 Jan 2026 23:22:17 +0000
Message-ID: <476413.patch.cac8f4a3b18b@nixpkgs.nixlore.dev>
In-Reply-To: <476413@nixpkgs.nixlore.dev>
References: <476413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476413/commits/cac8f4a3b18beab6712ac9343d12abf1dd39eeb5
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have been failing since before GCC 15.
---
 pkgs/by-name/ml/mlterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index 6bf34c6aa950..cb26d752d698 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -251,5 +251,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     mainProgram = desktopBinary;
+    # https://github.com/arakiken/mlterm/issues/157
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
