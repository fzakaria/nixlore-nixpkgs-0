From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Thu, 02 Apr 2026 20:17:31 +0000
Message-ID: <506086.c4180259121@nixpkgs.nixlore.dev>
In-Reply-To: <506086@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#issuecomment-4180259121
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should i add this?
```patch
diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
index b400ae1a3fb2..c0c1ac2fd6bd 100644
--- a/pkgs/by-name/mi/minizip-ng/package.nix
+++ b/pkgs/by-name/mi/minizip-ng/package.nix
@@ -14,7 +14,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "minizip-ng";
+  pname = "minizip-ng" + lib.optionalString enableCompat "-compat";
   version = "4.1.0";
 
   src = fetchFromGitHub {
```
