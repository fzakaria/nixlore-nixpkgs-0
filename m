From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:48:59 +0000
Message-ID: <497465.rc3082951228@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3082884068@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3082884068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082951228
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +          --cpu="*" \
> +          --ignore-scripts \
> +          --no-progress \
> +          --frozen-lockfile \
> +          --os="*"
> +
> +        bun --bun ${./canonicalize-node-modules.ts}
> +        bun --bun ${./normalize-bun-binaries.ts}

Added inline comments above both Bun helper invocations describing that they canonicalize the `.bun` package view and rebuild `.bin` symlinks so the vendored fixed-output `node_modules` tree stays deterministic.
