From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 13:59:03 +0000
Message-ID: <536604.rc3492242726@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3491639694@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3491639694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3492242726
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -4,83 +4,78 @@
> [...]
>      "checkFunctionDirs"
>    ];
> -in
> +  extendDrvArgs =
> +    finalAttrs:
> +    attrs@{
> +      pname,
> +      version,

It will not cause any issues because you are relaxing a requirement. So it is impossible to cause any issues. The question is, do you want to require a `src` attribute or not?
