From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 14:22:30 +0000
Message-ID: <445583.rc2375983013@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2375823499@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2375823499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375983013
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,64 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        Restart = "on-failure";
> +        Slice = "ringboard.slice";
> +      };
> +    };
> +
> +    systemd.user.slices.ringboard = {

Sure. The idea is that if you just rename the slice from `ringboard` to `session-ringboard`, it will automatically become a subslice of `session.slice` (you can verify this with `systemctl --user status`)

This will make the slice and its units inherit the properties of `session.slice`, which is meant for services needed for the graphical session to work properly. I'm not sure whether it's actually configured differently, or whether it just *allows* you to configure the slice differently, but according to the docs `session.slice` should be optimized for rapid scheduling and non-intensive work, making the service more responsive.
