From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: add package option
Date: Thu, 05 Feb 2026 07:36:51 +0000
Message-ID: <487125.rc2767543947@nixpkgs.nixlore.dev>
In-Reply-To: <487125.patch.c4edd6575fbb@nixpkgs.nixlore.dev>
References: <487125@nixpkgs.nixlore.dev> <487125.patch.c4edd6575fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487125#discussion_r2767543947
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -178,7 +180,7 @@ in
>          Type = "forking";
>          GuessMainPID = true;
>          UMask = 7;
> -        ExecStart = "${tmuxCmd} new -d ${pkgs.terraria-server}/bin/TerrariaServer ${lib.concatStringsSep " " flags}";
> +        ExecStart = "${tmuxCmd} new -d ${cfg.package}/bin/TerrariaServer ${lib.concatStringsSep " " flags}";

<h6> Non-blocking nit: Not required for approval. Apply or ignore at your own discretion.</h6>
<h6>This proposed nit would be beneficial for the code in question, but it may not be directly related to the changes being made in this pull request. If it's not worth the effort to apply this, simply leave a comment stating this is best left for another pull request.</br></br>*For more information, consult issue <a href=https://www.github.com/NixOS/nixpkgs/issues/387072>#387072</a>.*</h6>
```suggestion
        ExecStart = "${tmuxCmd} new -d ${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
```
We can make use of `getExe` here to make sure the path is still correct even if the package changes to have multiple outputs in the future, or the binary name changes.
