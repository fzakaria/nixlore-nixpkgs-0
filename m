From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-cli: Incorrect installation
Date: Mon, 22 Dec 2025 03:20:04 +0000
Message-ID: <471997.c3680223508@nixpkgs.nixlore.dev>
In-Reply-To: <471997@nixpkgs.nixlore.dev>
References: <471997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471997#issuecomment-3680223508
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for checking, [@jiegec](https://github.com/jiegec)!
> 
> The problem seems to be that the nixpkgs build just runs `buildGoModule`, which does not trigger the `package-custom-resources` make target from https://github.com/aws/copilot-cli/blob/mainline/Makefile.
> 
> The Homebrew formula has probably been fixed in the meantime and just runs `make`, which includes that target.
> 
> I see two possible solutions:
> 
>     * add `make package-custom-resources` to the build
I prefer this one.
