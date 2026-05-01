From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 14:47:31 +0000
Message-ID: <515180.c4359853106@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4359853106
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This can also be achieved by the PR author of the version update running resholve manually, which would allow all of the Python 2 stuff to be moved to the resolve repo.

It doesn't, really, because it ignores the part where I said makeWrapper is useless for shell libraries. These can't be wrapped; they have to be ~patched (or leave consumers to discover and specify the library's dependencies by trial/error). This tends to be prohibitively tedious whether done with a patch file or substitute*, and uncontrolled overmatching with substitute* is a great footgun.

---

> Just curious, if resholve could be rewritten into something maintainable using this as a library -- https://github.com/drewwalton19216801/rush-sh

Anyone's welcome to reimplement resholve on any parser they imagine is capable of parsing enough wild shell/bash not to be a waste of their time. 

This looks like a vibecoded POSIX-facing shell with a specific kind of "Comprehensive" test suite. I'd be astonished if it's fit for purpose.
