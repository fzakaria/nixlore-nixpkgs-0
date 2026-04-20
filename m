From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 21:06:19 +0000
Message-ID: <509595.rc3113671612@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112848622@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112848622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113671612
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +              }
> +            )
> +          );
> +          default = { };
> +          apply = lib.mapAttrs (_: v: v.value);
> +          description = ''
> +            Flags to pass to the service process.
> +            The key is the flag name (e.g. `"--port"`), the value is the flag value.

sub commands would just get different modules, where we would set argv to something like `[ (lib.getExe pkgs.nix) "flake" ]` and then use flags as usual. the main question is probably how multiple modules should be exposed in that case. but since that is not answered yet in this PR it seems a bit out of scope. But it's already good to think about it
