From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 14 Jul 2026 21:22:40 +0000
Message-ID: <496769.rc3582713418@nixpkgs.nixlore.dev>
In-Reply-To: <496769.rc2909874004@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.rc2909874004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r3582713418
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +
> +      mounts = lib.optional isCustomDataDir {

I did try with `StateDirectory` but that approach doesn't appear to work alongside `DynamicUser` - the service couldn't access it no matter what I did (though it's been a while since I touched this PR).

I'm not familiar with `serviceConfig.BindPaths`, I'll have to look into it - I've been running this version of the service for a few months (admittedly without using it all that much), so I can investigate and see how it pans out.
