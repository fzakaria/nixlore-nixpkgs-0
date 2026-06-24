From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Wed, 24 Jun 2026 17:00:12 +0000
Message-ID: <503256.c4791725602@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4791725602
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chris,

I think the (short-term) fix would be to run the tests one at a time.

However, I'm not familiar with Qt unit testing/CTest. Can you advise on
a flag to pass to `./bin/legacytests` to make it run sequentially, and
not in parallel?

Once we have that, I'll make a PR to Nixpkgs to adjust `checkPhase` with
the relevant flag, and once that's merged, we can get this PR rebased
and merged, too.

(Also, I note this Deskflow Nixpkg has `platforms` set to
`lib.platforms.linux`, but IIRC Deskflow supports Darwin too, so this
needs to be tweaked)

Thanks,

On 23.06.2026 20:13, Chris Rizzitello wrote:
>sithlord48 left a comment (NixOS/nixpkgs#503256)
>
>I do recall seeing this on our CI once but I don't recall ever fixing it or seeing it happen again.
>
>The only thing i can think of here is that the I18NTests is running while the Settings test is running. Both are reading from the same file. The settings test is trying to check that the current value of the language settings is its default value but its not since the i18n test just changed it to korean.
>
>I think you need to run the test series.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4785541245
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
