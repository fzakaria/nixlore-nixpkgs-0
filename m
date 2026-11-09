From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Mon, 09 Nov 2026 19:55:05 +0000
Message-ID: <585319.c6749919620@nixpkgs.nixlore.dev>
In-Reply-To: <585319@nixpkgs.nixlore.dev>
References: <585319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585319#issuecomment-6749919620
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being late, I got distracted with another issue while testing this and then forgot to come back.

One thing to note is that [bubblewrap](https://search.nixos.org/packages?channel=unstable&query=bubblewrap#show=bubblewrap) is Linux-only, which is why the [draft](https://github.com/NixOS/nixpkgs/compare/master...Dietr1ch:nixpkgs:dev/dsh) I had is slightly different.

[It seems that we can use](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/sandbox/sandbox-local/src/index.ts#L142) either `bwrap` or landlock in Linux, and seatbelt on MacOS.

That `landlock-run` command isn't around in my `nix-index`, but there's a package for `landrun` which I'm guess is a different helper. This makes the decision to pick `bwrap` easier I guess.
