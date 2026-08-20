From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:34:53 +0000
Message-ID: <547171.rc3821143332@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821143332
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                            binary,
> +                        ],
> +                        capture_output=not args.verbose,
> +                        check=True,
> +                        text=True,
> +                    )
> +            except subprocess.CalledProcessError as e:
> +                raise SecretsError(f"Error generating '{entry}': {e.stderr}")

Transient failures are not atomic and have no rollback
Run 1: We have a `base` generator and a `derived` generator everything generates cleanly
User changes `derived` generator, and breaks it in the process
Run 2: User has to manually regenerates base generator, and not forget that he changed `derived` without regenerating:
```
$ nixos-vars generate -F .#... -g base
'base' (forced)
'derived' (dependency 'base' has changed)
Generating 'base'
Generating 'derived'
Error generating 'derived': boom: transient failure in derived
exit: 1
```
base    = base-v1786623713084043769      <- new
derived = derived-from(base-v1786623693975504867)   <- still the old one
User fixes `derived` generator and regenerates, forgets to set `-g derived`
```
$ nixos-vars generate -F .#...
Skipping 'base'
Skipping 'derived'
Successfully (re)run 0 generator(s).
exit: 0
```
`derived` stays stale, and a possible unsecure password. but the cli reports everything is correct.
