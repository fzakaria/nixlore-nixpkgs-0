From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Wed, 04 Feb 2026 17:13:10 +0000
Message-ID: <444217.c3848699712@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3848699712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be nice to mark it as broken:

```patch
diff --git i/pkgs/by-name/fl/flint/package.nix w/pkgs/by-name/fl/flint/package.nix
index 93d0a17f1550..cc9605783a82 100644
--- i/pkgs/by-name/fl/flint/package.nix
+++ w/pkgs/by-name/fl/flint/package.nix
@@ -100,5 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     homepage = "https://www.flintlib.org/";
     downloadPage = "https://www.flintlib.org/downloads.html";
+    # > checking for library containing cblas_dgemm... no
+    broken = withBlas && stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isLinux && stdeinv.hostPlatform.isAarch64;
   };
 })
```
