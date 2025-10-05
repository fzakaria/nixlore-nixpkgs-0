From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogen: init at 0.6.2
Date: Sun, 05 Oct 2025 10:12:55 +0000
Message-ID: <448777.rc2404399666@nixpkgs.nixlore.dev>
In-Reply-To: <448777.patch.bff87305ed7f@nixpkgs.nixlore.dev>
References: <448777@nixpkgs.nixlore.dev> <448777.patch.bff87305ed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448777#discussion_r2404399666
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogen/package.nix b/pkgs/by-name/ch/changelogen/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pnpm run build
> +
> +    runHook postBuild
> +  '';
> +
> +  dontNpmPrune = true;
> +
> +  doInstallCheck = true;

this phase here does nothing:
```
changelogen> Running phase: installCheckPhase
changelogen> no Makefile or custom installCheckPhase, doing nothing
```
either remove the line, or provide a command to test Changelogen in its installed form
