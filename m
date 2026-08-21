From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:14:27 +0000
Message-ID: <547171.rc3830461521@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821117686@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821117686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830461521
X-GitHub-Login: lassulus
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

should be taken care of in a backend instead if the cli. backends can track state in whatever way they want and they get the graph, so if they want to update on changes edges it's a decision a backend can take
