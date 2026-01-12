From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 12 Jan 2026 13:50:28 +0000
Message-ID: <454600.rc2682362465@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2682362465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon-wg/package.nix b/pkgs/by-name/ny/nylon-wg/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +          --replace-fail "Exec(\"ip\"" "Exec(\"${iproute2}/bin/ip\""
> +    ''
> +    +
> +      # Replace "/sbin/ifconfig" and "/sbin/route" with absolute path
> +      lib.optionalString stdenv.isDarwin ''
> +        substituteInPlace core/sys_darwin.go \
> +            --replace-fail "/sbin/route" "${darwin.network_cmds}/bin/route"
> +        substituteInPlace core/sys_darwin.go \

```suggestion
            --replace-fail "/sbin/route" "${darwin.network_cmds}/bin/route" \
```
