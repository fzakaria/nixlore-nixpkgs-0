From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 03 Mar 2026 13:20:51 +0000
Message-ID: <486412.rc2878240278@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2877459408@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2877459408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2878240278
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

i get the following error after removing `overrideModAttrs`

```
@nix { "action": "setPhase", "phase": "buildPhase" }
go: go.mod requires go >= 1.26 (running go 1.25.7; GOTOOLCHAIN=local)
```
