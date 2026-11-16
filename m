From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Mon, 16 Nov 2026 18:18:35 +0000
Message-ID: <551532.rc4589678196@nixpkgs.nixlore.dev>
In-Reply-To: <551532.patch.0af4e38cc5fd@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.patch.0af4e38cc5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4589678196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
> @@ -41,6 +42,24 @@ buildPythonPackage rec {
>      systemd-python
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'entry_points={' 'entry_points={"console_scripts": ["proton-vpn-daemon = proton.vpn.daemon.__main__:run_forever"],'

```suggestion
      --replace-fail \
        'entry_points={' \
        'entry_points={"console_scripts": ["proton-vpn-daemon = proton.vpn.daemon.__main__:run_forever"],'
```
Nit
