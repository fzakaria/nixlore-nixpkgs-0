From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Tue, 28 Jul 2026 15:43:48 +0000
Message-ID: <541149.r4799058465@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#pullrequestreview-4799058465
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> > Hopefully there will be more work on the syncthing side. If you haven't, try to search [this](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+secret+systemd.services&type=code) codebase. I'm sure that someone else had a problem like this but it's buried.
> 
> That was a lot of spelunking, but I was able to find another module/service that passes secrets through the CLI, [Jigasi](https://github.com/NixOS/nixpkgs/blob/7a0be4de73fff4fdb44f00d21f6cc7f230f2b0f8/nixos/modules/services/networking/jigasi.nix#L200-L203):
> 
> ```nix
> --secret="$(cat ${cfg.componentPasswordFile})" \
> --user_name="${cfg.userName}" \
> --user_domain="${cfg.userDomain}" \
> --user_password="$(cat ${cfg.userPasswordFile})" \
> ```
> 
> So it seems there's precedent, just not used if there's any other option available (understandable). Every other implementation I found relies on passing files around if that's an option for the program, replacing on the config file during `ExecStartPre` so it doesn't end up in the Nix store/logs, or passing as environment variables if again that's an option for the program.

Although I am unfamiliar with the `/nixos/modules/services/networking/jigasi.nix` security requirements, expanding secrets in CLI arguments leaks local credentials. Whether this should be ignored depends on the use case. For example, locally leaking the device's location in https://github.com/nix-community/home-manager/pull/5819 could be considered acceptable.
