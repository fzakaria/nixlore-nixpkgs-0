From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sat, 01 Aug 2026 03:06:05 +0000
Message-ID: <544831.rc3694456035@nixpkgs.nixlore.dev>
In-Reply-To: <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev> <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#discussion_r3694456035
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -1,194 +1,115 @@
> [...]
> +    passthru
> +    disableBreakingUpdates
> +    stageModules
>      ;
> 
> +  pname = if useFHSEnv then "${pname}-unwrapped" else pname;
> +
> +  libPath = if (!useFHSEnv) then lib.makeLibraryPath (targetPkgs args) else null;

```suggestion
  libPath = if !useFHSEnv then lib.makeLibraryPath (targetPkgs args) else null;
```
but no need for the `!` anyway
