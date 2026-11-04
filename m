From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use systemdLibs instead of systemd
Date: Wed, 04 Nov 2026 22:44:24 +0000
Message-ID: <583222.rc4474283691@nixpkgs.nixlore.dev>
In-Reply-To: <583222.patch.eabd36bdadcf@nixpkgs.nixlore.dev>
References: <583222@nixpkgs.nixlore.dev> <583222.patch.eabd36bdadcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583222#discussion_r4474283691
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
> @@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
>      install -Dm444 $src/README.md $out/share/doc/dbus-broker/README
>  
>      sed -i $out/lib/systemd/{system,user}/dbus-broker.service \
> -      -e 's,^ExecReload.*busctl,ExecReload=${systemd}/bin/busctl,'
> +      -e 's,^ExecReload.*busctl,ExecReload=/run/current-system/sw/bin/busctl,'

```suggestion
```

We can just completely drop this line since there is no `ExecReload` anymore in the upstream unit. No one noticed when upstream removed that.
