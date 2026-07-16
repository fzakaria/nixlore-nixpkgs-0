From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.957 -> 4.2.985
Date: Thu, 16 Jul 2026 09:02:27 +0000
Message-ID: <542338.r4712101334@nixpkgs.nixlore.dev>
In-Reply-To: <542338@nixpkgs.nixlore.dev>
References: <542338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542338#pullrequestreview-4712101334
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, tested the update script, GUI opens, thanks for splitting it up to smaller parts :)

I did a similar patch (outside of nixpkgs) and got to this same solution.
Do we know why upstream broke the AppImage? Those 3 bytes are zeroed out for some reason, but the the [AppImage specification](https://github.com/AppImage/AppImageSpec/blob/master/draft.md#type-2-image-format) states that:
> **MUST** contain the magic hex 0x414902 at offset 8 (https://github.com/probonopd/AppImageKit/issues/144)

From [upstream's changelog](https://www.beeper.com/changelog/desktop/4.2.972) this seems to be relevant:
> Fixed Beeper failing to launch on Linux systems that have AppImageLauncher installed

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
