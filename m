From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Thu, 02 Jul 2026 08:00:01 +0000
Message-ID: <529840.c4863510586@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4863510586
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HigherOrderLogic Not specifically this PR, to my understanding it's because the `steelix` derivation re-uses the same grammars built for the latest `helix` release but with the queries created for the updated grammars that are used for `steelix`/`helix` from `master`.

I noticed this with nushell a few days ago (and I may be using a few weeks old nixpkgs). The definitive solution would be using the same script used by the helix derivation to maintain another lockfile in nixpkgs with the exact grammar versions as we already do for `helix`.

Feel free to create an issue or directly open a PR I'm afraid I'll not have time to work on this until the weekend at least.

A temporary solution could be override the grammar's version using `.override` matching the one in https://github.com/mattwparas/helix/blob/6b7c7c6e0784d7c34295c24064deb36418c0b4b5/languages.toml#L381 for instance, let me know if it works if you try.
