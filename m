From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer-next: 1.0.0 -> 1.1.0
Date: Tue, 08 Sep 2026 03:09:49 +0000
Message-ID: <559100.rc3953972451@nixpkgs.nixlore.dev>
In-Reply-To: <559100.patch.28ce9e9c802e@nixpkgs.nixlore.dev>
References: <559100@nixpkgs.nixlore.dev> <559100.patch.28ce9e9c802e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559100#discussion_r3953972451
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
> @@ -93,9 +104,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace electron/main/utils/nativeLoader.ts \
> +    substituteInPlace electron/main/utils/nativeLoader.ts electron/main/services/recognition/fingerprint.ts \
>        --replace-fail 'process.resourcesPath' "'${shareDir}/resources'"
>  
> +    substituteInPlace electron.vite.config.ts \
> +      --replace-fail 'import { execSync } from "child_process";' 'import { readFileSync } from "fs";' \
> +      --replace-fail 'execSync("git rev-parse HEAD").toString()' 'readFileSync("COMMIT", "utf8")' \
> +      --replace-fail 'execSync("git log -1 --format=%cI").toString()' 'readFileSync("SOURCE_DATE_EPOCH", "utf8")'

Can we just hard code these to 0?  It would be simpler.
