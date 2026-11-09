From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 14:22:00 +0000
Message-ID: <574160.c6742387152@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6742387152
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FTR, `ssh` is already more insecure in that regards. Adding `--no-check-sigs` + `ssh-ng://` is strictly equivalent to the `ssh://` usecase except it explicitly require the permission to pass that flag.

Yes, I understand that pretty much. What I meant is that `ssh` being bad is ok because the expectations for it are (at least I expect) well known, but if people expect that `ssh-ng` does signature checks and we simply disable it (without a way for re-enabling it), this is bad.

This is why I think we should have a better handling of this situation. Couldn't `lix` instead treat `ssh` protocol as `ssh-ng` + `--no-check-sigs` internally? This would probably be the best way to ensure backwards compatibility, since it needs no changes in downstream projects, including `nixos-rebuild-ng`.
