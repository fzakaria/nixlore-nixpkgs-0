From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 03 Mar 2026 10:37:10 +0000
Message-ID: <486412.rc2877491166@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2877459408@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2877459408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2877491166
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    pnpmRoot = "frontend";
> +  };
> +
> +  overrideModAttrs = {
> +    preBuild = ''
> +      GOTOOLCHAIN=go1.26.0 wails build -compiler '${go_1_26}/bin/go' -tags webkit2_41 -o spotiflac
> +    '';
> +  };

> Apparently the following code was necessary to make the dependencies available to the buildPhase
> 
> ```
>   overrideModAttrs = {
>     preBuild = ''
>       wails build -tags webkit2_41 -o spotiflac
>     '';
>   };
> ```
> 
> building two times is necessary (?), this looks like a [Wails](https://github.com/wailsapp/wails) problem
> 
> Take a look at satisfactorymodmanager
> 
> https://github.com/NixOS/nixpkgs/blob/e6eae2ee2110f3d31110d5c222cd395303343b08/pkgs/by-name/sa/satisfactorymodmanager/package.nix#L78-L82
> 
> https://github.com/NixOS/nixpkgs/blob/e6eae2ee2110f3d31110d5c222cd395303343b08/pkgs/by-name/sa/satisfactorymodmanager/package.nix#L88-L92

before rebasing on main this was necessary, i will try to remove those lines as soon as i have time
