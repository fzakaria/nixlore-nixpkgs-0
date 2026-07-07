From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Tue, 07 Jul 2026 09:48:16 +0000
Message-ID: <539206.c4902434442@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4902434442
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `sharp` has been updated and the new version no longer compiles from source automatically (see https://github.com/lovell/sharp/releases/tag/v0.35.0 and https://sharp.pixelplumbing.com/install/#building-from-source). This should fix it:

```patch
diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 1d8b39af13f9..05951189cfe2 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Force build of sharp against native libvips (requires running install scripts).
     # This is necessary for supporting old CPUs (ie. without SSE 4.2 instruction set).
     pnpm config set nodedir ${nodejs_24}
-    pnpm install --force --offline --frozen-lockfile
+    npm explore sharp -- pnpm run build
 
     pnpm build
 
```
