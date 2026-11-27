From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Fri, 27 Nov 2026 10:51:52 +0000
Message-ID: <590318.rc4718477094@nixpkgs.nixlore.dev>
In-Reply-To: <590318.rc4718364909@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev> <590318.rc4718364909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#discussion_r4718477094
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -296,6 +296,9 @@ in
>      systemd.sockets.nix-daemon.wantedBy = [ "sockets.target" ];
>  
>      systemd.services.nix-daemon = {
> +      after = [ "nss-user-lookup.target" ];
> +      wants = [ "nss-user-lookup.target" ];

I tried this, but without `Wants=` the ordering is lost during `switch-to-configuration`. The switch stops `nscd` first, which also stops `nss-user-lookup.target` (`nscd` has `requiredBy` on it), then restarts `nix-daemon`, then starts `nscd`. With only `After=`, the target has no job when `nix-daemon` restarts, so nix-daemon comes up while nscd is down:

```sh
stopping the following units: nscd.service
Stopped target User and Group Name Lookups.
restarting the following units: nix-daemon.service
Started Nix Daemon.
starting the following units: nscd.service
```

With `Wants=`, restarting `nix-daemon` pulls the target back in, and `nscd` starts before `nix-daemon`. I can drop `Wants=` if you'd prefer to solve this in `switch-to-configuration` instead, but I think that's a larger change than this PR.
