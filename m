From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Wed, 11 Feb 2026 18:59:50 +0000
Message-ID: <476183.r3786686063@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#pullrequestreview-3786686063
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's probably ok to merge, there's couple caveats that I noticed
- darwin builds don't work for me, but since ofborg doesn't complete hard to tell if they'll pass on hydra, will be a follow-up to make it better for darwin then (on some machines and/or on hydra). Since it's a new package might be worth taking a chance that it does build fine on hydra?
- there's diff that adds `bash` (not `defaultBash`) to `defaultShellUtils`, I'm not sure if that's best solution to some bazel rules failing without it, but evaluation which way is better and what are alternatives isn't very simple. So maybe having `bazel_{7,9}` have it and `bazel_8` not have it can be useful to collect a bit of diverse selection (if there's work to investigate it, could be possible to quickly check which bazel fits in, and/or if any issues relating to adding/not adding arise also may help with quick triage)

Reviewed-by: boltzmannrain <boltzmannrain@users.noreply.github.com>
