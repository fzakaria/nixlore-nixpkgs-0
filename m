From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:12:45 +0000
Message-ID: <547171.rc3820991548@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3820991548
X-GitHub-Login: Qubasa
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

if the generator wrapped by bubblewrap generated a symlink as an out file that points somewhere on the system, `set_secret` which is executed outside of bubblewrap will happily follow that symlink and write there
