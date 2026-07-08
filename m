From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Wed, 08 Jul 2026 07:26:57 +0000
Message-ID: <533995.rc3542036321@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454060621@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454060621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3542036321
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

Done! `LoadCredential` now runs over every setting ending in `File`. I made the four valid options explicit `nullOr externalPath` types under `services.qui.settings`, but everything else is parametric and uniform. So there should only be one place to modify if upstream ever adds/removes options. And hopefully that's easily discoverable for users too.
