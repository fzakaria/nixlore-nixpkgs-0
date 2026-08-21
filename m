From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:36:40 +0000
Message-ID: <547171.rc3830619113@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820991548@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820991548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830619113
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                        text=True,
> +                    )
> +            except subprocess.CalledProcessError as e:
> +                raise SecretsError(f"Error generating '{entry}': {e.stderr}")
> +
> +            for file in generator.files.values():
> +                try:
> +                    set_secret(args, config, generator, file, out_dir / file.name)

`set_secret` is only meant to read from the generator's output, so writing is not an issue. One could instead read from some external path using this method, but that would be equivalent to using `--set` (once I implement the logic for that, that is), so I'm not sure that's really an issue.
