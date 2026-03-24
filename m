From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 13:23:47 +0000
Message-ID: <446307.c4118269654@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4118269654
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favor of this, at least in this PR that you want to get merged asap, as it will bring in additional complexity and risk of breakage when upstream updates. And imo/experience there is no need for back up as everything should be defined in nix. I've deleted var and etc crowdsec dirs countless times, without any problem or loss of config. So if you want to explore that path, a separate PR seems appropriate.

I also think now that it's probably easier to avoid trying to separate `/etc/` and `/var/lib` (for crowdsec).

> Also I didn't see any testing of each cscli subcommands in the tests you added. That would be nice to have.

Should be doable :+1: although I wouldn't include _every_ possible combination (maybe).

Now the last big question is: How do we create the files?
- `systemd.tmpfiles` isn't possible since the files don't get created after a rebuild
- `environment.etc`:
  - Advantages:
    - We can use nix code to generate the content of the files
  - Disadvantages:
    - We can only create files in `/etc`
- Startup a service which executes a bash script which creates all files and directories.
  - Advantages:
    -  We can pretty much do the same [as](https://github.com/crowdsecurity/crowdsec/blob/master/build/debian/postinst) [upstream](https://github.com/crowdsecurity/crowdsec/blob/master/build/debian/rules) (I think those two scripts are the only important ones?)
  - Disadvantages:
    - Would that still be reproduceable? I think yes, because you just need to execute the script/service to setup everything up
    - breaking changes in crowdsec would require the user to remove all files first since the files aren't created declaratively anymore (or we include a pre-step in the script to remove every file and directory anyhow before creating them)

What do you guys think?
