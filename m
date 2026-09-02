From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:52:36 +0000
Message-ID: <558890.rc3917558036@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917558036
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,48 +1,94 @@
> [...]
> +  env.CGO_ENABLED = 0;
> +
> +  subPackages = [
> +    "cmd/tsgo"
> +  ];
> +
> +  postInstall = ''
> +    ln -s "$out/bin/tsgo" "$out/bin/tsc"

Since this PR deprecated the `typescript-go` package, `bin/tsgo` might be removed.

```suggestion
    mv "$out/bin/tsgo" "$out/bin/tsc"
```
