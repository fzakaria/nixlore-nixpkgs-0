From: "noisesfromspace" <noisesfromspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: mastodon-tootctl broken when using sudo-rs
Date: Wed, 06 May 2026 09:42:03 +0000
Message-ID: <435839.c4386818903@nixpkgs.nixlore.dev>
In-Reply-To: <435839@nixpkgs.nixlore.dev>
References: <435839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435839#issuecomment-4386818903
X-GitHub-Login: noisesfromspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `systemd-run` works pretty well:

```bash
❯ sudo systemd-run \
  --pty \
  --uid=mastodon \
  --gid=mastodon \
  --property=EnvironmentFile=/nix/store/jnkv9rj0z941jx6ky7nx3xh8ddz56212-mastodon.env \
  --property=EnvironmentFile=-/var/lib/mastodon/.secrets_env \
  --property=EnvironmentFile=/run/agenix/mastodon \
  --property=WorkingDirectory=/nix/store/szhcm8k8wx6sp2d81wg79gz41jgnf2y5-glitch-soc-84c7414 \
  --wait \
  --collect \
  /nix/store/szhcm8k8wx6sp2d81wg79gz41jgnf2y5-glitch-soc-84c7414/bin/tootctl --help        
Running as unit: run-p238898-i238899.service
Press ^] three times within 1s to disconnect TTY.
`/nix/store/szhcm8k8wx6sp2d81wg79gz41jgnf2y5-glitch-soc-84c7414` is not writable.
Bundler will use `/tmp/bundler20260506-238900-p5xfmw238900' as your home directory temporarily.
WARNING:  database "mastodon" has a collation version mismatch
DETAIL:  The database was created using collation version 2.40, but the operating system provides version 2.42.
HINT:  Rebuild all objects in this database that use the default collation and run ALTER DATABASE mastodon REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.
Commands:
  tootctl accounts SUBCOMMAND ...ARGS                # Manage accounts
  tootctl cache SUBCOMMAND ...ARGS                   # Manage cache
  tootctl canonical_email_blocks SUBCOMMAND ...ARGS  # Manage canonical e-mai...
  tootctl domains SUBCOMMAND ...ARGS                 # Manage account domains
  tootctl email_domain_blocks SUBCOMMAND ...ARGS     # Manage e-mail domain blocks
  tootctl emoji SUBCOMMAND ...ARGS                   # Manage custom emoji
  tootctl feeds SUBCOMMAND ...ARGS                   # Manage feeds
  tootctl help [COMMAND]                             # Describe available com...
  tootctl ip_blocks SUBCOMMAND ...ARGS               # Manage IP blocks
  tootctl maintenance SUBCOMMAND ...ARGS             # Various maintenance ut...
  tootctl media SUBCOMMAND ...ARGS                   # Manage media files
  tootctl preview_cards SUBCOMMAND ...ARGS           # Manage preview cards
  tootctl search SUBCOMMAND ...ARGS                  # Manage the search engine
  tootctl self-destruct                              # Erase the server from ...
  tootctl settings SUBCOMMAND ...ARGS                # Manage dynamic settings
  tootctl statuses SUBCOMMAND ...ARGS                # Manage statuses
  tootctl tree                                       # Print a tree of all av...
  tootctl upgrade SUBCOMMAND ...ARGS                 # Various version upgrad...
  tootctl version                                    # Show version

          Finished with result: success                      
Main processes terminated with: code=exited, status=0/SUCCESS
               Service runtime: 4.822s
             CPU time consumed: 4.764s
                   Memory peak: 292.3M (swap: 0B)
```
