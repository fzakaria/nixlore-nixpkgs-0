From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 08:12:54 +0000
Message-ID: <519448.rc3361337714@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361337714
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +        --polkit-agent-helper-path ${config.node.pkgs.polkit.out}/lib/polkit-1/polkit-agent-helper-1 \
> +        --root-user-password ${user.password} \
> +        --ydotool-drv-store-path ${config.node.pkgs.ydotool}
> +  '';
> +  cosmicTestDesktop = config.node.pkgs.makeDesktopItem {
> +    name = "cosmicTest";
> +    desktopName = "COSMIC NixOS VM test (${testName})";
> +    exec = "${cosmicTest}/bin/cosmicTest";

```suggestion
    exec = lib.getExe' cosmicTest "cosmicTest";
```

That being said, this might even be better off as

```suggestion
    exec = "cosmicTest";
```

See https://github.com/NixOS/nixpkgs/issues/308324
