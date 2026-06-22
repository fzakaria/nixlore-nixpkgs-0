From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Mon, 22 Jun 2026 19:29:34 +0000
Message-ID: <533115.c4772226048@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4772226048
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze These reports (python313Packages, python314Packages, it’s the same for CI) makes me think of [#533115 (comment)](https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3445714120) Maybe this `disabled = pythonOlder "3.7";` should be kept?

I'm afraid I'm not sure what you mean. 🤔

`python313Packages` and `python314Packages` are the two package sets that are currently built regularly on Hydra and therefore cached. So the behavior of nixpkgs-review here is expected. Package sets for earlier Python versions are either provided as attributes but not cached (for more recent Python versions) or not provided as attributes at all (for EOL Python versions). For the latter, `disabled = pythonOlder "..."` is effectively dead code, which we don't like to keep around. There's even a tracking issue for removing outdated `pythonOlder` usages: https://github.com/NixOS/nixpkgs/issues/312288.

> @thunze I increased the amount of retries, in case timing is the issue for darwin failure.

Unfortunately this doesn't seem to help. The [logs](https://github.com/thunze/nixpkgs-review-gha/actions/runs/27973144807/job/82784110925#step:6:588) suggest that the JACK server still fails to start. I don't know if that's a general problem with JACK on darwin though. If JACK and jack-client work fine outside of Nix builds on darwin, we could consider disabling the tests for darwin. If you can't test/maintain on darwin, restricting `meta.platforms` to Linux for now is also an option.
