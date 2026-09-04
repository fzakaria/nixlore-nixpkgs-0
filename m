From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Fri, 04 Sep 2026 00:13:26 +0000
Message-ID: <550580.c5533800518@nixpkgs.nixlore.dev>
In-Reply-To: <550580@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#issuecomment-5533800518
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review :+1: 

> These are optional nits.

I like these and have implimented them.

> For the flags, we can easily use `lib.cli.toCommandLineShellGNU` on the implementation, and have this option be an `attrsOf (nullOr (oneOf (listOf (nullOr (oneOf bool str number)) bool str number)`
> 
> Alternatively, `lib.types.anything` also works. Either way, we will need a `defaultText` saying something along the lines of `input for 'lib.cli.toCommandLine'`.

As for the modifiers option I have changed its type to `attrsOf anything` and passed it into `lib.join " " (lib.cli.toCommandLineGNU { } value.modifiers)` to generate a space-separated string of modifiers. I also added the defaultText value
