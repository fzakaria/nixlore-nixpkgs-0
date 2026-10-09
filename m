From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Fri, 09 Oct 2026 13:03:55 +0000
Message-ID: <471466.c6081447110@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-6081447110
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tend to introduce an explicit option for worker_processes with default auto

Sounds like the most sensible approach here.

> default_server is more hard IMO. I don't think we should require anyone to explicitly set one. @Ma27 do you have opinions on this?

I don't know what we'd do here other than replicating upstream behavior.
Can't we ignore warnings from the new gixy? I think every linter has some sort of `--exclude` flag.

Alternatively, I have this in roughly every "base nixos config" I've ever touched:

```nix
      virtualHosts."catchall" = {
        default = true;
        rejectSSL = true;
        locations."/" = {
          return = "400";
        };
      };
```

Doing this if no default exists might also be an option.
But I have a weak preference for my first proposal.

EDIT: oopsie, I should've looked at the diff before replying to responses, AFAIU we now ignore the default-server thing? In that case I'm fine with the current solution :sweat_smile:
