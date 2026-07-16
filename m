From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Thu, 16 Jul 2026 08:11:32 +0000
Message-ID: <503858.c4989630323@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4989630323
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prescientmoon Thanks for the kind words.

> So if I understand things correctly, the helper will replace (possibly nested) attrsets containing a _secret attribute with a placeholder string/some-other-format-specific-bit-of-syntax. The helper then generates a script one can call at the beginning of the respective systemd service for replacing the placeholders.

Exactly.

> do the secrets remain substituted in place until the next activation? If yes, I guess the replacement script will just do nothing new on subsequent runs?

Yes the secrets remain in place forever. The replacement script will delete and re-create the config file on each invocation, even if the secrets did not change.

> does the file where the replacement happens need to exist beforehand, or is it simply created by the replacement script?

It is created, as well as parent directory tree.

> if I remove service foo from my config, will the configuration containing the secrets remain on disk? (assuming I wasn't using an impermanence-based setup) If yes, would it be feasible to store all such "configs with secrets substituted-in" in a separate directory and simply symlink them in the correct place? (or would that run into permission issues?)

That's a great idea. I'll have to think about how to implement this. But currently the config stays forever.

---

Note that all the answers I gave on the behavior existed before this PR. That is what the previous `genJqSecretsReplacement` did already. I just gutted out that function and created a more generic function retaining this behavior and accepting a new argument so it could work on any config.

Not changing the behavior was intentional, to avoid scope creeping the PR and increasing the chances of merging it.
