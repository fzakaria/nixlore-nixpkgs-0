From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.equals: hardcode function attr names
Date: Thu, 16 Apr 2026 12:58:35 +0000
Message-ID: <507394.rc3093335843@nixpkgs.nixlore.dev>
In-Reply-To: <507394.rc3045170769@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev> <507394.rc3045170769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394#discussion_r3093335843
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -43,9 +41,16 @@ let
> [...]
> +      functionNames = [
> +        "canExecute"
> +        "emulator"
> +        "emulatorAvailable"
> +        "isCompatible"
> +        "staticEmulatorAvailable"
> +      ];
> +      removeFunctions = a: removeAttrs a functionNames;

Ok I propose moving `functionNames` one level up, and inline the function, so we save one  `let` env.
