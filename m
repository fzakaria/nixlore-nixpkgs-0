From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.4.4 -> 2.4.5
Date: Sun, 06 Dec 2026 17:28:01 +0000
Message-ID: <598317.rc4817917061@nixpkgs.nixlore.dev>
In-Reply-To: <598317.patch.01f93ed4d3d6@nixpkgs.nixlore.dev>
References: <598317@nixpkgs.nixlore.dev> <598317.patch.01f93ed4d3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598317#discussion_r4817917061
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preBuild
>  
>      cd ./packages/cli
> -    bun --bun ./script/build.ts --single --skip-install
> +    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep

Required, else `ripgrep` will be bundled into the binary and nix failes since access to the web is prohibited. 

Relevant commit: https://github.com/anomalyco/opencode/commit/c14d7ad4f3cbb7fd81fd164427bfc67527f2fa07
