From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: drop email requirement
Date: Mon, 16 Feb 2026 18:10:48 +0000
Message-ID: <489983.rc2813567931@nixpkgs.nixlore.dev>
In-Reply-To: <489983.patch.e65f8ef10622@nixpkgs.nixlore.dev>
References: <489983@nixpkgs.nixlore.dev> <489983.patch.e65f8ef10622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489983#discussion_r2813567931
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -544,7 +556,12 @@ let
>            # Check if a new order is needed
>            # We can only renew if the list of domains has not changed.
>            # We also need an account key. Avoids #190493
> -          if cmp -s domainhash.txt certificates/domainhash.txt && [ -e '${certificateKey}' ] && [ -e 'certificates/${keyName}.crt' ] && [ -n "$(find accounts -name '${data.email}.key')" ]; then
> +          if cmp -s domainhash.txt certificates/domainhash.txt && [ -e '${certificateKey}' ] && \
> +            [ -e 'certificates/${keyName}.crt' ] && \
> +            [ -n "$(find accounts -name '${
> +              if (data.email != null) then data.email else "nomail@example.com"

Wrong placeholder email


```suggestion
              if (data.email != null) then data.email else "noemail@example.com"
```
