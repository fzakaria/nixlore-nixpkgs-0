From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 23:38:55 +0000
Message-ID: <461637.rc2529243909@nixpkgs.nixlore.dev>
In-Reply-To: <461637.rc2529005725@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev> <461637.rc2529005725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#discussion_r2529243909
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
> @@ -1,16 +1,61 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bundler bundix
> +#!nix-shell -i bash -p bundler bundix nixfmt
> +# shellcheck shell=bash

That won't work.

The issue is not the script name, but the shebang.

```
[nix-shell:~/tmp/nixpkgs/nixos-unstable]$ shellcheck maintainers/scripts/update-ruby-packages.bash

In maintainers/scripts/update-ruby-packages.bash line 1:
#!/usr/bin/env nix-shell
^-- SC1008 (error): This shebang was unrecognized. ShellCheck only supports sh/bash/dash/ksh/'busybox sh'. Add a 'shell' directive to specify.

For more information:
  https://www.shellcheck.net/wiki/SC1008 -- This shebang was unrecognized. Sh...
```

And anyway, my nit is that this is not a good idea to make that part of the filename. The filename is the public (yet internal) API for the scripts. Whenever this ends-up changing from one interpreter to another, it would be nice if this was transparent to the end-users, no? (But that's, like, my opinion...)
