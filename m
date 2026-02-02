From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove pkexec setuid wrapper
Date: Mon, 02 Feb 2026 11:53:58 +0000
Message-ID: <485657.c3834678609@nixpkgs.nixlore.dev>
In-Reply-To: <485657@nixpkgs.nixlore.dev>
References: <485657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3834678609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The helper lost the setuid requirement in the last polkit bump and it has
been announced in its release notes. I have not seen such announcement for
pkexec.

If you verify that pkexec works even without setuid, I would gladly drop
the wrapper. And ideally the build warning should be removed upstream.

I believe pkexec is part of freedesktop so it should be available by
default at least with `services.graphical-desktop.enable`.

On Sat, 31 Jan 2026, 21:51 Grimmauld, ***@***.***> wrote:

> *LordGrimmauld* left a comment (NixOS/nixpkgs#485657)
> <https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3829312241>
>
> Is that actually accurate though? At least polkit-agent-helper-1 doesn't
> need to be suid since it now has a socket service, and the nixos wrapper
> for it was already removed. And i do question why pkexec should be
> default-included on nixos. Even if pkexec itself needs to be suid, do we
> *really* want it default-enabled?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3829312241>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY7BXJFPHISWVD3GT7D4JUIVTAVCNFSM6AAAAACTRDZUNGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTQMRZGMYTEMRUGE>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
