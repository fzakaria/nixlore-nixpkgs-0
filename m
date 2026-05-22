From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemoon: init at 2.15
Date: Fri, 22 May 2026 16:50:01 +0000
Message-ID: <522654.rc3289946014@nixpkgs.nixlore.dev>
In-Reply-To: <522654.patch.b31abe3fd302@nixpkgs.nixlore.dev>
References: <522654@nixpkgs.nixlore.dev> <522654.patch.b31abe3fd302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522654#discussion_r3289946014
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluemoon/package.nix b/pkgs/by-name/bl/bluemoon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  preInstall = ''
> +    make bluemoon.6
> +  '';
> +

```suggestion
doCheck = true;

nativeCheckIputs = [versionCheckHook ];
```

Some safety checks would be cool. This one just checks the output of `program --version` with the specified version.

Just don't forget to set it as an input.
