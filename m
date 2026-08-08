From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 08 Aug 2026 21:08:50 +0000
Message-ID: <443747.rc3741655534@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3741655534
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  installTargets = [
> +    "install"
> +  ]
> +  ++ lib.optionals systemdSupport [
> +    "install-systemd"
> +  ];

### 
```suggestion
  ];
  
  postInstall = ''
    wrapProgram $out/sbin/gophernicus --run 'export HOSTNAME="$(${lib.getExe' coreutils "uname"} -n)"'
  '';
```

You don't have to make this change but I think it would be beneficial, as currently all the configs hard-code their `-h` parameter to the _build_ machine's hostname, which doesn't make a lot of sense (you can check my [PR](https://github.com/NixOS/nixpkgs/pull/516749/changes#diff-32e77c55348cdcd70163865b72c1e6807992aa52a8d605f05c46021886a20fe3R62) for reference if you'd like).
