From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lightdm: `users.conf` is created by module but not used
Date: Fri, 18 Sep 2026 21:19:47 +0000
Message-ID: <564091.c5736318635@nixpkgs.nixlore.dev>
In-Reply-To: <564091@nixpkgs.nixlore.dev>
References: <564091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564091#issuecomment-5736318635
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bigger issue here seems to be that there are no maintainers marked. I only found [@aszlig](https://github.com/aszlig) in the maintainers list for the test.

Yeah, I was auto-assigned at some point because I [introduced](https://github.com/NixOS/nixpkgs/commit/d22b6fb10f30a65583deafa39eeb4f1285f1209b) the test in the first place as a regression test.

As for the issue at hand, I think it's not *entirely* redundant, since it's still read as a fallback if AccountsService fails or has been disabled. I wonder whether it would make sense if we'd manage the [default excludes](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/blob/aef1f7a119f0c174d3fbda04f1e5905446db498d/src/user-classify.c#L30) of AccountsService via the `hiddenUsers` option.

Another idea here would be to add an assertion if `services.accounts-daemon` is enabled and there are `hiddenUsers` defined. However this won't work because in a default NixOS config, there are the `nixbld*` users in the `hiddenUsers` list, which in turn would cause the assertion to always fail.

So, better suggestions welcome :D
