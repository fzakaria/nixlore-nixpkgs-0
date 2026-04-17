From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Fri, 17 Apr 2026 18:58:49 +0000
Message-ID: <510466.rc3102614117@nixpkgs.nixlore.dev>
In-Reply-To: <510466.rc3095209378@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev> <510466.rc3095209378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#discussion_r3102614117
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +          --frozen-lockfile \
> +          --os="*"
> +
> +        # Bun keys packages in node_modules/.bun by resolved-version directories,
> +        # and those selections can vary across platforms. Canonicalize that store
> +        # into a stable package-name view so the vendored node_modules hash tracks
> +        # package contents instead of Bun's platform-dependent layout details.
> +        bun --bun ${./canonicalize-node-modules.ts}

if you look back through the comments on the pr you can see that after this was introduced it started passing.
