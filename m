From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:37:11 +0000
Message-ID: <547171.rc3821157448@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821157448
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
> @@ -0,0 +1,308 @@
> [...]
> +        subprocess.run(
> +            command,
> +            env=env,
> +            check=True,
> +        )
> +    except subprocess.CalledProcessError as e:
> +        raise SecretsError(
> +            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"

e.stderr is always None as stderr is not captured
