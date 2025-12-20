From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Sat, 20 Dec 2025 11:10:30 +0000
Message-ID: <472650.rc2637050135@nixpkgs.nixlore.dev>
In-Reply-To: <472650.patch.2fc2e374cdc3@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.patch.2fc2e374cdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2637050135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
> @@ -39,17 +38,22 @@ let
> [...]
> +    hash = "sha256-nUUMosrb4QGZPpkDOmI0nSvanf2QpqzBvLbMbbdutVE=";
>    };
>  
> +  patches = [
> +    # Fix suricatasc socket path
> +    ./suricatasc-socket-path.patch
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.is64bit ./bpf_stubs_workaround.patch;

```suggestion
  ++ lib.optionals stdenv.hostPlatform.is64bit [
    ./bpf_stubs_workaround.patch
  ];
```
Prefer `lib.optionals` to `lib.optional`.
