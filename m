From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Sat, 23 Aug 2025 21:53:13 +0000
Message-ID: <436204.rc2296339098@nixpkgs.nixlore.dev>
In-Reply-To: <436204.rc2296263920@nixpkgs.nixlore.dev>
References: <436204@nixpkgs.nixlore.dev> <436204.rc2296263920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436204#discussion_r2296339098
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5773,6 +5773,10 @@ with pkgs;
>    jre = jdk;
>    jre_headless = jdk_headless;
>  
> +  jre11_minimal = callPackage ../development/compilers/openjdk/jre.nix {
> +    jdk = jdk11;
> +    jdkOnBuild = buildPackages.jdk11;
> +  };

As per https://github.com/NixOS/nixpkgs/pull/422077#issuecomment-3033037082 I think bypassing CI is correct in this case.
