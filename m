From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: Add zstd and bzip2 to hydra-server's PATH
Date: Fri, 31 Jul 2026 21:14:48 +0000
Message-ID: <547786.rc3693407677@nixpkgs.nixlore.dev>
In-Reply-To: <547786.patch.a057770de161@nixpkgs.nixlore.dev>
References: <547786@nixpkgs.nixlore.dev> <547786.patch.a057770de161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547786#discussion_r3693407677
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -398,6 +398,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        requires = [ "hydra-init.service" ];
>        after = [ "hydra-init.service" ];
> +      path = [ pkgs.zstd ]; # zstd binary is used to serve logs if they are compressed with zstd

And bzip2? See https://github.com/NixOS/hydra/blob/8f7a4c43e11f6c44b3ceaed58b37fce3655f4346/subprojects/hydra/lib/Hydra/View/NixLog.pm#L19-L31
