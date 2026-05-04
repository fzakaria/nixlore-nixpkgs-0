From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zapp
Date: Mon, 04 May 2026 09:30:07 +0000
Message-ID: <515143.rc3180576675@nixpkgs.nixlore.dev>
In-Reply-To: <515143.patch.11a88ed4561e@nixpkgs.nixlore.dev>
References: <515143@nixpkgs.nixlore.dev> <515143.patch.11a88ed4561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515143#discussion_r3180576675
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-0jmYOfuAfmq8vJvWww6WHjt1J5nRbDDFNFi/vN5ANk8=";
> +
> +  meta = {
> +    description = "Flash ZSA keyboards from your terminal";
> +    homepage = "https://github.com/zsa/zapp";
> +    license = lib.licenses.mit;


[Zapp's license](https://github.com/zsa/zapp/blob/main/LICENSE.md) has a Commons Clause which makes it unfree, so it should be marked as such.

This pattern is used by [heynote](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/he/heynote/package.nix#L46-L49) and [vidmerger](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/vi/vidmerger/package.nix#L40-L43):

```suggestion
    license = with lib.licenses; [
      mit
      commons-clause
    ];
```
