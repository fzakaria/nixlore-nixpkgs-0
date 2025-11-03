From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sha1collisiondetection: set meta.mainProgram
Date: Mon, 03 Nov 2025 20:37:11 +0000
Message-ID: <458233.patch.39ec4feeb712@nixpkgs.nixlore.dev>
In-Reply-To: <458233@nixpkgs.nixlore.dev>
References: <458233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458233/commits/39ec4feeb7127155da2a12701b7b9ed2094ee65f
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets `meta.mainProgram = "sha1dcsum"`.

This lets `nix run nixpkgs#sha1collisiondetection` do something useful,
namely run `sha1dcsum`.
---
 pkgs/by-name/sh/sha1collisiondetection/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/sha1collisiondetection/package.nix b/pkgs/by-name/sh/sha1collisiondetection/package.nix
index 4f65e3034f16..eed1b14d274b 100644
--- a/pkgs/by-name/sh/sha1collisiondetection/package.nix
+++ b/pkgs/by-name/sh/sha1collisiondetection/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ leenaars ];
     license = licenses.mit;
+    mainProgram = "sha1dcsum";
   };
 }
