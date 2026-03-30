From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 08:31:07 +0000
Message-ID: <497465.rc3008320615@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3008183573@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3008183573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3008320615
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      bun install \
> +        --ignore-scripts \
> +        --no-progress \
> +        --frozen-lockfile \
> +        --filter ./apps/desktop \
> +        --filter ./apps/server \
> +        --filter ./apps/web \

Not directly. In the build shell, `./apps/{desktop,server,web}` expands to three positional arguments, so `bun install` would only see one `--filter` flag and the other paths would no longer be paired with `--filter`. I switched this to a small loop instead, which keeps the repeated-flag semantics while still removing the duplication.
