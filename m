From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.0 -> 1.31.3, nixos/bcachefs: Use out-of-tree module.
Date: Wed, 24 Sep 2025 05:20:33 +0000
Message-ID: <444428.rc2374433679@nixpkgs.nixlore.dev>
In-Reply-To: <444428.patch.7582c9166d53@nixpkgs.nixlore.dev>
References: <444428@nixpkgs.nixlore.dev> <444428.patch.7582c9166d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444428#discussion_r2374433679
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcachefs-kernel-module/default.nix b/pkgs/os-specific/linux/bcachefs-kernel-module/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
> +    runHook postInstall
> +  '';
> +

```suggestion

passthru = {
  inherit (bcachefs-tools.passthru) tests;
};

```
