From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 31 Dec 2025 18:21:42 +0000
Message-ID: <464322.c3702655264@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3702655264
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the late response

No worries!

> The `rules` interface is experimental and fine-grained. You can think of `rules` as being a bit like `systemd.services` or `environment.etc`. It's a low-level interface for defining PAM rulesets. Meanwhile things like `services.nginx` or `programs.ssh` are the higher-level interfaces that offer whole features. That's what `pamOpts` is about.

Oh, I see. I wasn't sure how they fit together but this explanation clears it up. Thanks!

> Double-check me on this, but: I think it's fine to merge this with `enableUMask` defaulting to `false` _even if_ we later decide that we want to enable it by default, because `false` is equivalent to the current state. We can tackle the idea of changing the default umask value separately.

Yes, you're right, this PR with the `enableUMask = false` default is equivalent to the current state.

I also agree with merging this separately from default `umask` value change, so that users who wish to can explicitly enable the PAM module / customize their `umask` until that discussion is settled.
