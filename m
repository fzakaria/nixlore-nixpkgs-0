From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.12.1 -> 1.13.0
Date: Mon, 22 Sep 2025 18:22:31 +0000
Message-ID: <443899.c3320666871@nixpkgs.nixlore.dev>
In-Reply-To: <443899@nixpkgs.nixlore.dev>
References: <443899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443899#issuecomment-3320666871
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this update regressed `fetchFromGitHub`. I get paths now instead of hashes. Reverting to 0.12.1 resolves the issue for me.
> 
> ```diff
> -    hash = "sha256-rfCwMn2msiRoIvhsdK6hyp3BjDy5AGziX4Or0cb9bKc=";
> +    hash = "path: /nix/store/6dbnr03nv862rmk208s84jmdr92y9bca-source";
> ```

This is happening because you override the default implementation of nix with lix.

Needs to be fixed here: https://git.lix.systems/lix-project/nixos-module/src/commit/3f09a5eb772e02d98bb8878ab687d5b721f00d16/overlay.nix#L11-L22
