From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: run all commands through a single FHS environment
Date: Tue, 11 Aug 2026 10:22:39 +0000
Message-ID: <551010.r4905165722@nixpkgs.nixlore.dev>
In-Reply-To: <551010@nixpkgs.nixlore.dev>
References: <551010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551010#pullrequestreview-4905165722
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think un-pkgs-by-naming the unwrapped package is counterproductive, especially since that's the package that the bot can actually update, and not the wrapper.

You can just set something like this in the wrapper package, no (even if that's good practice at all, because wrapping a package doesn't make it free all of a sudden)?

```nix
{
  meta = {
    inherit (kiro-cli-unwrapped.meta)
      description
      homepage
      ...
      ;
    mainProgram = "foobar";
    unfree = false;
  };
}
```
