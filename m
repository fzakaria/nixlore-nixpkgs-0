From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Write all pam.d config in a single derivation
Date: Sun, 26 Jul 2026 06:57:11 +0000
Message-ID: <525102.rc3651961483@nixpkgs.nixlore.dev>
In-Reply-To: <525102.patch.f072535eb284@nixpkgs.nixlore.dev>
References: <525102@nixpkgs.nixlore.dev> <525102.patch.f072535eb284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525102#discussion_r3651961483
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2594,7 +2589,26 @@ in
> [...]
> +                printf '%s' "''${services[$i]}" > "$out/$i"
> +              done
> +            '';
> +      in
> +      lib.mapAttrs' (name: service: {
> +        name = "pam.d/${name}";
> +        value.source = "${pamd}/${name}";
> +      }) enabledServices;

sorry for chiming in too late, why not link the pamd directory in one go, akin to [fontconfig](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fontconfig.nix#L631)?
```nix
  environment.etc."pam.d".source = pamd;
```
yes, eval-wise there would be no difference, `enabledServices` is not evaluated twice, but it's still redundant, since all of them are included in the common pamdir
