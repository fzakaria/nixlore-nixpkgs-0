From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 12:07:16 +0000
Message-ID: <455502.rc2503149299@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500459601@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500459601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2503149299
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    hash = "sha256-dZ5gVcrBNeyyZ10rU0HQaHUisL3sBZanTusPjMME8lk=";
> +  };
> +
> +  patches = [
> +    ./sqlite.patch
> +  ];
> +
> +  nodejs = nodejs;

Hmm if I remove it, the resulting files are not pointing to nodejs_latest binary:

```console
$ nix-build -E 'with import ./. {}; corepack.overrideAttrs (old: { nodejs = nodejs_latest; })'
…
$  head -1 result/bin/corepack 
#!/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node
$ git reset --hard
HEAD is now at 725aee4d98e2 corepack: init at 0.34.1
$ nix-build -E 'with import ./. {}; corepack.overrideAttrs (old: { nodejs = nodejs_latest; })'
…
$  head -1 result/bin/corepack 
#!/nix/store/2473ifz5wy3fsx2mpicfa7bk4dqj02cs-nodejs-24.11.0/bin/node
```
