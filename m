From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packages to be orphaned (please consider adopting)
Date: Tue, 27 Oct 2026 16:58:43 +0000
Message-ID: <576945.c6448186412@nixpkgs.nixlore.dev>
In-Reply-To: <576945@nixpkgs.nixlore.dev>
References: <576945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576945#issuecomment-6448186412
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      Off topic:
>      It’s probably been mentioned in the past. But, would be cool if this can show up as part of evaluating nix configuration.
>      Print list of packages/derivations that have no maintainer, or at risk of becoming orphan.
>      Obvious benefit here is reaching a wider audience. Of course, should be able to silence the message if one does not care or running in automated fashion (ie, CI).
@debtquity You can get this using [problems.matchers](https://nixos.org/manual/nixpkgs/stable/#sec-problems) like this:
```
          config.problems.matchers = [
            {
              kind = "maintainerless";
              handler = "warn";
            }
          ];
```
But be prepared for a lot of output
