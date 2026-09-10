From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 3.1.0 -> 3.2.0
Date: Thu, 10 Sep 2026 23:04:54 +0000
Message-ID: <561952.c5626610518@nixpkgs.nixlore.dev>
In-Reply-To: <561952@nixpkgs.nixlore.dev>
References: <561952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561952#issuecomment-5626610518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this patch makes nixosTests.immich pass:


```diff
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 161daef5d26d..fa0132d46521 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -183,6 +183,7 @@
     # install node_modules and built files in $out
     # upstream uses pnpm deploy to build their docker images
     pnpm --filter immich deploy --prod --no-optional "$packageOut"
+    pnpm --dir "$packageOut/node_modules/sharp" exec npm run build
 
     # remove build artifacts that bloat the closure
     find "$packageOut/node_modules" \( \
```
