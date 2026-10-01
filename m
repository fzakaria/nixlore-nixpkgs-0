From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Thu, 01 Oct 2026 08:01:22 +0000
Message-ID: <568905.rc4153141314@nixpkgs.nixlore.dev>
In-Reply-To: <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4153141314
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +          "package.json",
> +          JSON.stringify(
> +            { name: "cline-runtime", private: true, dependencies },
> +            null,
> +            2,
> +          ) + "\n",
> +        );
> +        EOF

I would create a separate file for that and then just:


```suggestion
        cp ${./runtime-deps.mjs} "$runtimeDir/runtime-deps.mjs"
```
