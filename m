From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:30:34 +0000
Message-ID: <547171.rc3830569057@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821117686@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821117686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830569057
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
> @@ -0,0 +1,308 @@
> [...]
> +        generator = config.generators[item]
> +
> +        if item in regenerate:
> +            print(f"- '{item}' (forced)")
> +            order.append(item)
> +            continue
> +
> +        for dep in generator.dependencies:

Yes, regenerations are inherently conservative. For example, changing the generator script will not regenerate the secret either. This was an intentional design choice. Doing otherwise would require the backends to somehow keep track of the provenance of each secret (i.e. what dependencies, prompts, etc were part of its declaration). In practice, it's often useful to be able to, for example, refactor a generation script without invalidating all pre-existing keys generates by it or whatnot.

I guess the best I can do is stress this a bit harder in the documentation.
