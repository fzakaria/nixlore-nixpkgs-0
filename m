From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Thu, 12 Feb 2026 09:55:14 +0000
Message-ID: <486473.rc2797879677@nixpkgs.nixlore.dev>
In-Reply-To: <486473.rc2797869566@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.rc2797869566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2797879677
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hyprwhspr-rs.nix b/nixos/modules/services/misc/hyprwhspr-rs.nix
> @@ -0,0 +1,36 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        # Load API keys from env file (- prefix means ignore if missing)
> +        EnvironmentFile = "-%h/.config/hyprwhspr-rs/env";

Please take a look at my example of this in the vencloud pr: https://github.com/NixOS/nixpkgs/pull/374132/changes#diff-b0c798ce7772d7cb02b9b692257eee7c59f32e1688b652065722f96f2e39e9cc for more info.
