From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.0.0 -> 3.1.0
Date: Sat, 09 May 2026 20:38:02 +0000
Message-ID: <518489.rc3213857248@nixpkgs.nixlore.dev>
In-Reply-To: <518489.rc3213844253@nixpkgs.nixlore.dev>
References: <518489@nixpkgs.nixlore.dev> <518489.rc3213844253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518489#discussion_r3213857248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -36,16 +36,15 @@ buildNpmPackage (finalAttrs: {
> [...]
>      # install proper version and branch info
>      echo "${finalAttrs.version}-nix" > apps/draupnir/version.txt
>      echo "main" > apps/draupnir/branch.txt
>  
>      # we already set the version and branch above
> -    substituteInPlace apps/draupnir/package.json \
> -      --replace-fail " && npm run describe-version && npm run describe-branch" ""
> +    sed -i "/build:assets/d" apps/draupnir/package.json

We call npm run with --if-present, so the implemented solution is fine.
