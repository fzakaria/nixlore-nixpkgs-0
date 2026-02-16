From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: drop email requirement
Date: Mon, 16 Feb 2026 18:10:14 +0000
Message-ID: <489983.rc2813566335@nixpkgs.nixlore.dev>
In-Reply-To: <489983.patch.e65f8ef10622@nixpkgs.nixlore.dev>
References: <489983@nixpkgs.nixlore.dev> <489983.patch.e65f8ef10622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489983#discussion_r2813566335
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -17,7 +17,17 @@ let
> [...]
> +    acmeServer: data:
> +    mkHash (
> +      lib.concatStringsSep " " (
> +        [
> +          (toString acmeServer)
> +          data.keyType
> +        ]
> +        ++ lib.optionals (data.email != null) [ data.email ]

This logic results in different output depending on whether you explicitly or implicitly use the placeholder email due to the extra space. Here's a solution (Note I made a var for placeholderEmail)
```suggestion
          (if (data.email != null) then data.email else placeholderEmail)
        ]
```
