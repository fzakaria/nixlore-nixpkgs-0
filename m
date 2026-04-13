From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Mon, 13 Apr 2026 11:05:51 +0000
Message-ID: <444137.rc3072547546@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r3072547546
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/librepods.nix b/nixos/modules/programs/librepods.nix
> @@ -0,0 +1,38 @@
> [...]
> +    environment.systemPackages = with pkgs; [ librepods ];
> +    users.groups.librepods = { };
> +
> +    security.wrappers.librepods = {
> +      source = lib.getExe pkgs.librepods;
> +      capabilities = "cap_net_admin+ep";
> +      owner = "root";
> +      group = "librepods";

```suggestion
      group = "librepods";
      permissions = "u+rx,g+x";
```

The wrapper is currently not limited to the `librepods` group. This should fix this.
