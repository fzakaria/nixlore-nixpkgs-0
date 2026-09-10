From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: add restartTrigger for env file
Date: Thu, 10 Sep 2026 13:01:23 +0000
Message-ID: <534319.rc3979314495@nixpkgs.nixlore.dev>
In-Reply-To: <534319.rc3948936768@nixpkgs.nixlore.dev>
References: <534319@nixpkgs.nixlore.dev> <534319.rc3948936768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534319#discussion_r3979314495
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -105,6 +105,9 @@ in
>        environment = {
>          HOME = "/var/lib/private/newt";
>        };
> +      # restart on rebuild if the env file has changed
> +      restartTriggers = [ cfg.environmentFile ];

i was thinking of this: [systemd.path](https://www.freedesktop.org/software/systemd/man/latest/systemd.path.html?__goaway_challenge=meta-refresh&__goaway_id=0af65cc6b5205330173caadb4335844d). Adding a path unit to this would do the same here
