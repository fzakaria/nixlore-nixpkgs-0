From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 14:17:38 +0000
Message-ID: <563253.rc4016602963@nixpkgs.nixlore.dev>
In-Reply-To: <563253.rc4016445906@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.rc4016445906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016602963
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  buildInputs = [
> +    libcap
> +    libseccomp
> +    openssl
> +    pps-tools
> +  ];
> +
> +  configurePhase = ''

e.g. (with my proposed optional seccomp)


```nix
  wafConfigureFlags = [
    "--refclock=all"
    ...
  ]
  ++ lib.optionals withSeccomp [ "--enable-seccomp" ] ...

```
