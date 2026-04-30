From: "bluemonk" <bluemonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: clarify profileDir option documentation
Date: Thu, 30 Apr 2026 18:26:52 +0000
Message-ID: <514837.rc3170044619@nixpkgs.nixlore.dev>
In-Reply-To: <514837.rc3164215907@nixpkgs.nixlore.dev>
References: <514837@nixpkgs.nixlore.dev> <514837.rc3164215907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514837#discussion_r3170044619
X-GitHub-Login: bluemonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -76,7 +76,12 @@ in
>      profileDir = mkOption {
>        type = path;
>        default = "/var/lib/qBittorrent/";
> -      description = "the path passed to qbittorrent via --profile.";
> +      description = ''
> +        The path passed to qbittorrent via --profile.
> +        Please note that the resulting systemd service will be run with some very strict security controls,

> """ Note: this and any path defined in `serverConfig` pointing to `/home/*` will require overwriting `services.qbittorrent.serviceConfig.ProtectHome` to false. """ the above would be my recommendation for how to word this. 

Thank you, this is worded much better. 

However I'm not sure it's enough to set `ProtectHome` to false. I haven't tested it, but I tried to override it with ad-hoc `ReadWritePaths` and it didn't work. Hence the comment about `PrivateUsers` and `ProtectSystem`. 

I'll do more tests this weekend and I'll come back to the PR.

> and a nit-pick, the issue mentioned has been labelled an enhancement not bug report.

True, I'll reword it. Thanks for pointing that out.
