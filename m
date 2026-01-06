From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glslang: modernize
Date: Tue, 06 Jan 2026 16:41:09 +0000
Message-ID: <477412.rc2665551894@nixpkgs.nixlore.dev>
In-Reply-To: <477412.rc2665418288@nixpkgs.nixlore.dev>
References: <477412@nixpkgs.nixlore.dev> <477412.rc2665418288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477412#discussion_r2665551894
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
> @@ -26,48 +24,32 @@ stdenv.mkDerivation rec {
>      "dev"
>    ];
>  
> -  # These get set at all-packages, keep onto them for child drvs
> -  passthru = {
> -    spirv-tools = spirv-tools;
> -    spirv-headers = spirv-headers;
> -  };

The "keep them on for child derivations" comment makes me believe there exist derivations that refer to `glslang.spirv-tools` and `glslang.spirv-headers` and those will no longer resolve, leading to an eval failure.

The way to do this nicely, maybe, is to keep the passthrough with a throw telling the story you tell in the previous comment, under `lib.optionalAttrs config.allowAliases`.

What do you think?
