From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchsvn, fetchsvnssh: enable strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 10:17:16 +0000
Message-ID: <552753.rc3835790801@nixpkgs.nixlore.dev>
In-Reply-To: <552753.rc3816162563@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev> <552753.rc3816162563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753#discussion_r3835790801
X-GitHub-Login: SFrijters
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

Done.
