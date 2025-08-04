From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add passthru.updateScript
Date: Mon, 04 Aug 2025 12:16:34 +0000
Message-ID: <430817.c3150376210@nixpkgs.nixlore.dev>
In-Reply-To: <430817@nixpkgs.nixlore.dev>
References: <430817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430817#issuecomment-3150376210
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Oh so the nix-update-script is actually not necessary is what you are saying?

It's not strictly necessary, but I add it to all my maintained packages, even an empty one.
It allows us to manually trigger the update script.

```bash
nix-shell --pure maintainers/scripts/update.nix --argstr package oscar
```

Having a customized updater is especially useful for packages like this one that use pre-release tags.


https://github.com/NixOS/nixpkgs/blob/0c6730477ece3f0b4ec3a72fb10796f12d711bd2/pkgs/README.md?plain=1#L868-L1023

>I'm confused because the latest tag is 1.6.1 while the version on nixpkgs master is 1.6.0 

The updating PR https://github.com/NixOS/nixpkgs/pull/429298 simply has not been reviewed yet.
If you think the PR is important, you can add a :+1: reaction and/or a review comment.

https://github.com/NixOS/nixpkgs/blob/9737ba35b6632467d5c6d6e3037a6b452aca0924/.github/PULL_REQUEST_TEMPLATE.md?plain=1#L44

>What is the cron schedule

You can check the number of items in the current queue here: https://nixpkgs-update-logs.nix-community.org/~supervisor/queue.html.
I'm not familiar with the cron schedule details either.
We might find more information by looking at the https://github.com/nix-community/nixpkgs-update and https://github.com/NixOS/infra/ repositories.
