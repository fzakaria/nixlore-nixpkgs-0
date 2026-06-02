From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambaFull: fix samba-tool missing cryptography module
Date: Tue, 02 Jun 2026 09:15:08 +0000
Message-ID: <522031.rc3340041961@nixpkgs.nixlore.dev>
In-Reply-To: <522031.patch.a59124a4b0d5@nixpkgs.nixlore.dev>
References: <522031@nixpkgs.nixlore.dev> <522031.patch.a59124a4b0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522031#discussion_r3340041961
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -279,7 +279,8 @@ stdenv.mkDerivation (finalAttrs: {
>      python3Packages.dnspython
>      python3Packages.markdown
>      tdb
> -  ];
> +  ]
> +  ++ optional enableDomainController python3Packages.cryptography;

I'd personally prefer to use `lib.optionals`, so the diff will be nicer:

```suggestion
  ]
  ++ lib.optionals enableDomainController [
    python3Packages.cryptography
  ];
```

And also save room for future additional dependencies.
