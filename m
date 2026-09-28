From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs: update
Date: Mon, 28 Sep 2026 14:38:05 +0000
Message-ID: <550864.rc4123451402@nixpkgs.nixlore.dev>
In-Reply-To: <550864.patch.1b5c649e6f32@nixpkgs.nixlore.dev>
References: <550864@nixpkgs.nixlore.dev> <550864.patch.1b5c649e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550864#discussion_r4123451402
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
> @@ -79,6 +94,13 @@ in
>    nutils = brokenOnDarwin;
>    tkgui = brokenOnDarwin;
>  
> +  # pdf-font.scm imports srfi-69, which is no longer a builtin unit in CHICKEN 6.
> +  pdf = broken;
> +  # depends on pdf, which is broken
> +  ggplot = broken;

Do we have to explicitly mark dependencies like this broken?
