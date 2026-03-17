From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcs2l: init at 1.1.7. vcstool: drop
Date: Tue, 17 Mar 2026 19:34:24 +0000
Message-ID: <499630.rc2949132201@nixpkgs.nixlore.dev>
In-Reply-To: <499630.patch.fcc0c90b632e@nixpkgs.nixlore.dev>
References: <499630@nixpkgs.nixlore.dev> <499630.patch.fcc0c90b632e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499630#discussion_r2949132201
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcs2l/package.nix b/pkgs/by-name/vc/vcs2l/package.nix
> @@ -39,12 +40,17 @@ buildPythonApplication (finalAttrs: {
>  
>    doCheck = false; # requires network
>  
> -  pythonImportsCheck = [ "vcstool" ];
> +  pythonImportsCheck = [ "vcs2l" ];
> +
> +  passthru.updateScript = nix-update-script { };

Adding this is not needed (I am not sure, but I think buildPythonApplication adds it automatically)  :  
```bash
nix eval -f . pkgs.vcstool.passthru.updateScript 

[ "/nix/store/w35a8nwnl6vbrs7xf072iz4h0bzd9lrs-nix-update-1.14.0/bin/nix-update" ]
```
