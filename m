From: "epithet" <epithet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5: ds-640 can't be found
Date: Fri, 21 Aug 2026 18:33:47 +0000
Message-ID: <548146.c5373782630@nixpkgs.nixlore.dev>
In-Reply-To: <548146@nixpkgs.nixlore.dev>
References: <548146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548146#issuecomment-5373782630
X-GitHub-Login: epithet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with the same workaround. This configuration worked for me with 25.11, and stopped working in 26.05, where the `LD_LIBRARY_PATH` variable is no longer in my environment:
```nix
  hardware.sane = {
    enable = true;
    brscan4.enable = true;
  };
```
My root user has that variable, so maybe it has to do with `nix-env`?

EDIT: yes it is, it's better if I create a separate issue
