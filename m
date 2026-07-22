From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Wed, 22 Jul 2026 17:28:50 +0000
Message-ID: <534884.rc3632374633@nixpkgs.nixlore.dev>
In-Reply-To: <534884.rc3632268155@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev> <534884.rc3632268155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#discussion_r3632374633
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -10,20 +10,31 @@
> [...]
> +  arch =
> +    with stdenv.hostPlatform;
> +    if isx86_64 then
> +      "x64"
> +    else if isAarch64 then
> +      "arm64"
> +    else
> +      throw "Unsupported arch: ${stdenv.hostPlatform.system}";

I had overlooked this. I unified it by not using `with`.
