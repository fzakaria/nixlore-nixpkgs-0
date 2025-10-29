From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 16:31:53 +0000
Message-ID: <456709.rc2474196109@nixpkgs.nixlore.dev>
In-Reply-To: <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev> <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709#discussion_r2474196109
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 kloak -t $out/bin
> +
> +    runHook postInstall
> +  '';

oh, the upstream's `install` target does much more, you just need `installFlags`:
```suggestion
  installFlags = [
    "prefix=$(out)"
    "apparmor_dir=$(out)/etc/apparmor.d"
  ];
```
(parens here are Make's variable substitution, not Bash's command output substitution, they're escaped properly)

and the package contents are richer in the end:
```console
$ tree result* -a
result
├── bin
│   └── kloak
├── etc
│   └── apparmor.d
│       └── usr.bin.kloak
└── share
    └── man
        └── man8
            └── kloak.8.gz

7 directories, 3 files
```
