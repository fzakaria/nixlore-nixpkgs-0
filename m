From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Sun, 12 Apr 2026 09:31:31 +0000
Message-ID: <509106.rc3069270890@nixpkgs.nixlore.dev>
In-Reply-To: <509106.patch.ba315d644728@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev> <509106.patch.ba315d644728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#discussion_r3069270890
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -29,6 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      dbus
>    ];
>  
> +  preCheck = ''
> +    # The Nix sandbox sets TMPDIR outside /tmp, tests that nest HOME under a tempdir would no longer be nested under /tmp, failing policy assertions.
> +    export TMPDIR=/tmp
> +

```suggestion
```
