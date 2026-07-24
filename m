From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Fri, 24 Jul 2026 20:12:33 +0000
Message-ID: <541149.c5073944257@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5073944257
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully there will be more work on the syncthing side. If you haven't, try to search [this](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+secret+systemd.services&type=code) codebase. I'm sure that someone else had a problem like this but it's buried.

That was a lot of spelunking, but I was able to find another module/service that passes secrets through the CLI, [Jigasi](https://github.com/NixOS/nixpkgs/blob/7a0be4de73fff4fdb44f00d21f6cc7f230f2b0f8/nixos/modules/services/networking/jigasi.nix#L200-L203):

```nix
--secret="$(cat ${cfg.componentPasswordFile})" \
--user_name="${cfg.userName}" \
--user_domain="${cfg.userDomain}" \
--user_password="$(cat ${cfg.userPasswordFile})" \
```

So it seems there's precedent, just not used if there's any other option available (understandable). Every other implementation I found relies on passing files around if that's an option for the program, replacing on the config file during `ExecStartPre` so it doesn't end up in the Nix store/logs, or passing as environment variables if again that's an option for the program.

I checked (for a third time) [the Syncthing Relay codebase](https://github.com/syncthing/syncthing/blob/977f7901439b80141ef5f29b8b928eb751ab51e0/cmd/strelaysrv/main.go#L87-L108) and there's no file reading logic, not even off a configuration file. Also no environment variable logic. Only from the CLI args. [From the Go documentation](https://pkg.go.dev/flag#Parse):

> func Parse()
> Parse parses the command-line flags from [os.Args](https://pkg.go.dev/os#Args)[1:]. Must be called after all flags are defined and before flags are accessed by the program.

So yeah, a proper solution that makes `token` a full secret and handled like one would require changes in the Syncthing Relay codebase. Which I'd leave out of scope of this PR.

By the way, is there anything more I should be doing so this PR gets merged? I guess you don't have merge permissions?
