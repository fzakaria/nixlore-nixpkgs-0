From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchsvn, fetchsvnssh: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 19:39:41 +0000
Message-ID: <552753.rc3816162563@nixpkgs.nixlore.dev>
In-Reply-To: <552753.patch.b38dac0c5560@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev> <552753.patch.b38dac0c5560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753#discussion_r3816162563
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
> @@ -66,7 +66,10 @@ else
>      ]
>      ++ lib.optional sshSupport openssh;
>  
> -    SVN_SSH = if sshSupport then "${buildPackages.openssh}/bin/ssh" else null;
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +
> +    env.SVN_SSH = if sshSupport then "${buildPackages.openssh}/bin/ssh" else null;

```suggestion
    env = lib.optionalAttrs sshSupport { SVN_SSH = lib.getExe buildPackages.openssh; };
```
