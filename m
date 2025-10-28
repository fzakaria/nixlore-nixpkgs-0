From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: replace `ints.between 0 65535` with `lib.types.ints.u16`
Date: Tue, 28 Oct 2025 03:21:17 +0000
Message-ID: <456334.rc2467765794@nixpkgs.nixlore.dev>
In-Reply-To: <456334.rc2467687522@nixpkgs.nixlore.dev>
References: <456334@nixpkgs.nixlore.dev> <456334.rc2467687522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456334#discussion_r2467765794
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -795,7 +795,7 @@ in
>                      };
>                      options.HiddenServiceMaxStreams = lib.mkOption {
>                        description = (descriptionGeneric "HiddenServiceMaxStreams");
> -                      type = with lib.types; nullOr (ints.between 0 65535);
> +                      type = with lib.types; nullOr port;

```suggestion
                      type = with lib.types; nullOr ints.u16;
```
