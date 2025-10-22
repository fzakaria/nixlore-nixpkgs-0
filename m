From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Wed, 22 Oct 2025 20:45:18 +0000
Message-ID: <454600.rc2453311974@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2453311974
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nylon-wg/package.nix b/pkgs/by-name/ny/nylon-wg/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    + (
> +      # Replace "/sbin/ifconfig" and "/sbin/route" with absolute path
> +      lib.optionalString stdenv.isDarwin ''
> +        substituteInPlace core/sys_darwin.go \
> +            --replace-fail "/sbin/route" "${darwin.network_cmds}/bin/route"
> +            --replace-fail "/sbin/ifconfig" "${darwin.network_cmds}/bin/ifconfig"
> +      ''
> +    );

```suggestion
  postPatch =
    # Replace `Exec("ip"` on linux with absolute path
    lib.optionalString stdenv.isLinux ''
      substituteInPlace core/sys_linux.go \
          --replace-fail "Exec(\"ip\"" "Exec(\"${iproute2}/bin/ip\""
    ''
    +
      # Replace "/sbin/ifconfig" and "/sbin/route" with absolute path
      lib.optionalString stdenv.isDarwin ''
        substituteInPlace core/sys_darwin.go \
            --replace-fail "/sbin/route" "${darwin.network_cmds}/bin/route"
            --replace-fail "/sbin/ifconfig" "${darwin.network_cmds}/bin/ifconfig"
      '';

```
