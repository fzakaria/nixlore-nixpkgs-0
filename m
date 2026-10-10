From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 10 Oct 2026 20:49:30 +0000
Message-ID: <566996.c6102033779@nixpkgs.nixlore.dev>
In-Reply-To: <566996@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#issuecomment-6102033779
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we'd need somewhere to *set* `CX_ROOT` to, and we can't assume
that for the end-user.

We could use `/opt`, but that's not really acceptable for a NixOS user.
Maybe for Nix on foreign systems users.

We can't use `$HOME`, because that's not guaranteed to be acceptable
across the majority of systems, and I think that environment variable
will expand.

Given this is also an issue for Flatpaks, and I did try to package
Crossover for Flatpak (AIUI Codeweavers are investigating this, last
time I spoke with their team), I think there's value in coming up with a
common solution to store the license in `$XDG_STATE_HOME` or similar on
Codeweavers' side.

However, `wrapProgram` approaches are a hard 'no' from me.

On 10.10.2026 03:12, Thierry Delafontaine wrote:
>delafthi left a comment (NixOS/nixpkgs#566996)
>
>> This looks okay, but the problem is that you cannot register the application. I've tried to do so using a valid license and it's not working. CrossOver licenses are written in $CX_ROOT/etc which is in the read-only store. A possible way of doing this would be (created with the help of AI) that worked for me:
>
>They use an env variable. Maybe dumb suggestion but why can't we wrap crossover and set it with
>
>```bash
>wrapProgram $out/bin/crossover \
>  --set CX_ROOT <something>
>```
>
>
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/566996#issuecomment-6096449076
>You are receiving this because you were assigned.
>
>Message ID: ***@***.***>
Best wishes,
--
Dom Rodriguez
