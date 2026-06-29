From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 12:15:48 +0000
Message-ID: <536604.rc3491600765@nixpkgs.nixlore.dev>
In-Reply-To: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3491600765
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -4,83 +4,78 @@
> [...]
> -      fish "${writeScript "${name}-test" checkPhase}"
> -    '';
> -  }
> -)
> +      checkPhase = lib.optionalString doCheck ''
> +        export HOME=$(mktemp -d)  # fish wants a writable home
> +        fish "${writeScript "${name}-test" checkPhase}"
> +      '';

```suggestion
      checkPhase = lib.optionalString finalAttrs.doCheck ''
        export HOME=$(mktemp -d)  # fish wants a writable home
        fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
      '';
```
