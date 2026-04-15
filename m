From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 10:23:30 +0000
Message-ID: <506150.r4112510698@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4112510698
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yzhou216 and @dtomvan,

Thanks for bearing with me. Your reviews help a great deal, truly! 

I've been working fairly hard recently, and would be grateful if you could have a look at this latest revision. Please also check for my other open comments in the code and in this PR for details.

Main changes compared to the previous edition are:
- split into `mpm-unwrapped` and `mpm` packages (@dtomvan)
- fixed `nixpkgs-vet` warnings
- fixed package naming (@yzhou216)
- tested macOS, NixOS, **and** also Ubuntu 24.04

Please let me know if you can see any remaining issues, ranked by severity if possible:

1. Things that will work incorrectly in principle (like the lack of `finalAttrs` from previous iterations)
2. Things that work but notably complicate maintenance (like having both wrapped and unwrapped versions conditionally in one package, spotted by @dtomvan )
3. Things that work but are usually implemented differently (like the naming convention for (un)wrapped packages.
4. Things that are correct as such but look off (like the one pedantic nested `let in` I previously used)
5. If you disagree wit other reviewers' suggestions
6. other things

This is to better understand how far I am from a good enough PR.

Thanks 🙏🏼
