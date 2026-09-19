From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spice-vdagent: Fix desktop resize with user service
Date: Sat, 19 Sep 2026 22:58:28 +0000
Message-ID: <542968.rc4055105481@nixpkgs.nixlore.dev>
In-Reply-To: <542968.rc3897363687@nixpkgs.nixlore.dev>
References: <542968@nixpkgs.nixlore.dev> <542968.rc3897363687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542968#discussion_r4055105481
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
> @@ -29,5 +29,18 @@ in
>          ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagentd";

They mean making the package configurable by declaring it as an option that defaults to `pkgs.spice-vdagent` using [mkPackageOption](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.options.mkPackageOption).

You can find this pattern in many existing modules, [here's git-daemon](https://github.com/NixOS/nixpkgs/blob/f9b72bf8445d276c844cc11a600f08ca57c40138/nixos/modules/services/networking/git-daemon.nix#L34) for example.
