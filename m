From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: Restore use of NixOS-provided exiftool
Date: Sun, 21 Jun 2026 21:46:32 +0000
Message-ID: <533313.rc3449110308@nixpkgs.nixlore.dev>
In-Reply-To: <533313.rc3443594976@nixpkgs.nixlore.dev>
References: <533313@nixpkgs.nixlore.dev> <533313.rc3443594976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533313#discussion_r3449110308
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -171,9 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
> -    rm node_modules/.pnpm/node_modules/exiftool-vendored.pl

I've tried to place the deletes there, but pnpm seems to restore these packages in a later step. So I've placed it in the latest phase where also `makeBinPath` resists.

What I've tried exactly:
```bash
runHook preBuild

# If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
#rm node_modules/.pnpm/node_modules/exiftool-vendored.pl

find node_modules -type l -name "exiftool-vendored.pl" -delete
find node_modules -type f -path "*/node_modules/.bin/exiftool" -delete
find node_modules -type d -name "exiftool-vendored.pl@*" -exec rm -rf {} +

pnpm --filter immich build

runHook postBuild
```

The main difference would be, do we want to prevent vendored ExifTool as early as possible? I don't have an opinion on that.
