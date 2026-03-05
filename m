From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 08:53:10 +0000
Message-ID: <496253.rc2888588411@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2888588411
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,87 @@
> [...]
> -  in
> +    ''
> +    + lib.optionalString (grammars != null) ''
> +      if [ "$count" -ne ${toString (lib.length grammars)} ]; then
> +        echo "Expected ${toString (lib.length grammars)} custom grammars, found $count"
> +        exit 1
> +      fi
> +    ''

Can we avoid duplicating the code here? 
Feel free to declare other variables in the `let` expression and just reference a `${countGrammarsCheck}` at the end of the `runtimeDir`s build script.
