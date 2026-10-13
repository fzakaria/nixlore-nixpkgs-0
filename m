From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 06:24:59 +0000
Message-ID: <555427.c6139634916@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#issuecomment-6139634916
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, forgot that this: 

>     * Make the restart trigger conditional on the generated config. The fixed `/etc` string doesn’t track content changes:
>       ```nix
>       restartTriggers = lib.optionals (cfg.settings != { }) [
>         config.environment.etc."xdg/vellum/config.toml".source
>       ];
>       ```

was changed because of this comment: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r3908926560

(also some discussion about this in https://github.com/NixOS/nixpkgs/pull/558925)
