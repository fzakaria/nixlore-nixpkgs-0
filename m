From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 16:44:24 +0000
Message-ID: <552262.rc3797290921@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797247672@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797247672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797290921
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  # Upstream requires Bun >= 1.3.14, but Nixpkgs currently provides Bun 1.3.13.
> +  # Bypass the strict semver check to allow running under pkgs.bun until Nixpkgs updates Bun.
> +  postPatch = ''
> +    substituteInPlace packages/coding-agent/src/cli.ts \
> +      --replace-fail 'if (Bun.semver.order(Bun.version, MIN_BUN_VERSION) < 0)' 'if (false)'
> +  '';
> +
> +  # required until https://github.com/NixOS/nixpkgs/issues/255890 & https://github.com/NixOS/nixpkgs/issues/#335534 are fixed

```suggestion
  # required until https://github.com/NixOS/nixpkgs/issues/255890 & https://github.com/NixOS/nixpkgs/issues/335534 are fixed
```

Thanks for catching my typo
