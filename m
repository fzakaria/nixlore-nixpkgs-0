From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 1.0.0
Date: Thu, 19 Feb 2026 23:52:30 +0000
Message-ID: <489528.rc2830698541@nixpkgs.nixlore.dev>
In-Reply-To: <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev> <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528#discussion_r2830698541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
> @@ -1,55 +1,105 @@
> [...]
> +    ''
> +    + ''
> +      mkdir -p $out/share/{completions,man}
> +      ${emulator} "$out"/bin/comodoro${exe} manuals "$out"/share/man
> +      ${emulator} "$out"/bin/comodoro${exe} completions -d "$out"/share/completions bash elvish fish powershell zsh
> +    ''
> +    + lib.optionalString installManPages ''
> +      installManPage "$out"/share/man/*

I would recommend to place the man pages in a relative directory to not leave some files in share/man by accident that didn't belong there.
