From: "AbstractBeliefs" <AbstractBeliefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asterisk: fails to start due to incorrect documentation generation (taskpool)
Date: Thu, 14 May 2026 18:20:55 +0000
Message-ID: <520158.c4453506216@nixpkgs.nixlore.dev>
In-Reply-To: <520158@nixpkgs.nixlore.dev>
References: <520158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520158#issuecomment-4453506216
X-GitHub-Login: AbstractBeliefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be solved with `# cp /nix/store/a9zfr37chin8mpb99av1jvw5fvjb4msx-asterisk-22.8.2/var/lib/asterisk/documentation/core-en_US.xml /var/lib/asterisk/documentation/core-en_US.xml` or the like.

I think this needs added to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/asterisk.nix#L240 ?

I'm open to having a punt at it, but ideally I would like to chat with someone on IRC about doing it, I'm very new to nixos packaging.

It follows as well that the above reproduction is subtly incorrect - I expect this behaviour only occurs when:

1. Upgrading asterisk,
2. after the required running directories have been hydrated and,
3. when the contents of the documentation file changes in structure (eg, additional modules of parts of a module).

Consequently, the reproduction should be amended to include a preamble to the minimal configuration saying so (perhaps from a pre- to post-November 2025 version, when `taskpool` was added). This surprised me, as I'm relatively new to NixOS and I didn't expect that there would be behaviour like this where the state from a previous generation would cause a new generation to fail at runtime.

(of course, this is an idealistic view - a bug that causes my computer to catch fire will of course lend this state to a failing future generation, in the most extreme case 😉)
