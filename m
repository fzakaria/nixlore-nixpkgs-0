From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 17:02:02 +0000
Message-ID: <460710.rc2554205255@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2554134833@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2554134833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554205255
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -112,10 +111,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    env.OPENCODE_VERSION = finalAttrs.version;
>    env.OPENCODE_CHANNEL = "stable";
>  
> +  preBuild = ''

Here we symlink the actual platform dependent packages to their corresponding location. The packages are installed in the topmost `node_modules/.bun` directory with the `--cpu"*"` and `--arch="*"` flags. However, the build script expects them to be in `packages/opencode/node_modules`.

https://github.com/sst/opencode/blob/55df80b80e93e5061ef8d3671324b047dbd334cd/packages/opencode/script/build.ts#L86-L87
