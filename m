From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-required-mounts: Gracefully exit when derivation is absent
Date: Wed, 02 Sep 2026 09:21:52 +0000
Message-ID: <559053.rc3912611515@nixpkgs.nixlore.dev>
In-Reply-To: <559053.patch.de49de0a75f6@nixpkgs.nixlore.dev>
References: <559053@nixpkgs.nixlore.dev> <559053.patch.de49de0a75f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559053#discussion_r3912611515
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -291,7 +294,10 @@ def entrypoint() -> None:
>      with open(args.patterns, "r") as f:
>          patterns = json.load(f)
>  
> -    parsed_drv: dict = parse_derivation(args.derivation_path, args.nix_exe)
> +    parsed_drv: Optional[dict] = parse_derivation(args.derivation_path, args.nix_exe)

```suggestion
    parsed_drv: dict | None = parse_derivation(args.derivation_path, args.nix_exe)
```
