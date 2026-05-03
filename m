From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fut: mark darwin as broken
Date: Sun, 03 May 2026 06:00:48 +0000
Message-ID: <516042.patch.275c66aec12f@nixpkgs.nixlore.dev>
In-Reply-To: <516042@nixpkgs.nixlore.dev>
References: <516042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516042/commits/275c66aec12f8fd0096ac9f42512df872991596e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fut/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fu/fut/package.nix b/pkgs/by-name/fu/fut/package.nix
index 31e123e9ff3f..5641ab5ebccc 100644
--- a/pkgs/by-name/fu/fut/package.nix
+++ b/pkgs/by-name/fu/fut/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/fusionlanguage/fut/releases/tag/fut-${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin; # require macos-26
     maintainers = with lib.maintainers; [ chillcicada ];
     mainProgram = "fut";
   };
