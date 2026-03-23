From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 12:20:53 +0000
Message-ID: <502210.rc2974690437@nixpkgs.nixlore.dev>
In-Reply-To: <502210.rc2973324073@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.rc2973324073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2974690437
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
> @@ -0,0 +1,213 @@
> [...]
> +              --prefix PATH : ${path} \
> +              ${
> +                lib.concatMapAttrsStringSep " " (name: value: "--set ${name} ${toString value}") cfg.environment
> +              } \
> +              ${lib.pipe cfg.environmentFiles [
> +                (builtins.map (name: "--run '. ${name}'"))
> +                (lib.concatStringsSep "\n")
> +              ]}

I have not reviewed the overall to understand the big picture, but what I can tell you so far is:
1. Loading secrets into envvars make them available to children and some sibling processes (eg. `grep --text . /proc/*/environ`). See https://serverfault.com/a/1110351
So this sentence (already present before this PR) is problematic:
> Secrets should be added in environmentFiles instead of environment.

If the underlying software cannot consume its secrets securely, this is an issue.

2. Sourcing (with `.`) the environment file does not export the envvars to the wrapped program unless they're prefixed with `export` which they must not for `EnvironmentFile=`. Thus you may have to use some bash to `read` the names of the envvar and `export` them. Something like (not tested):
```done
while IFS='=' read -r n x; do test -z "$n" || export "$n"; done <${name}
```
3. There's a `lib.concatMapStringsSep`.

HTH
