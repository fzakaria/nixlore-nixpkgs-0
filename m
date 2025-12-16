From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Tue, 16 Dec 2025 04:43:20 +0000
Message-ID: <469914.rc2621748835@nixpkgs.nixlore.dev>
In-Reply-To: <469914.rc2621666273@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.rc2621666273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2621748835
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
> +    homepage = "https://github.com/ink0rr/rgl";
> +    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];
> +    mainProgram = "rgl";

> yes but while platforms like windows theoretically _could_ work, that doesnt mean the package should allow them. some of the reasons for that are:
> 
>     * lack of support in tooling (nixpkgs-review, ofborg, CI, caching)

I am working on the tooling for nix along with the team.

>     * no real way to check/test the package

I will do a `passthru.tests` for testing if an example addon get's built.

>     * possible runtime dependencies not being packaged and overall lack of support in nixpkgs
>
>     * rebuild cost
> 
>     * and many more
> 
> 
> on top of that, claiming support obviously implies you'll test the package on other platforms and maintain it


I agree to all of the above, however can you edit your suggestion to add platforms.windows as well? Because I will be wanted to test on windows because I do nix-on-windows and I am happy to test on windows and do possible runtime dependencies if required.
