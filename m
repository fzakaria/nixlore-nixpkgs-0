From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Tue, 14 Jul 2026 15:38:11 +0000
Message-ID: <503858.c4971042531@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4971042531
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibizaman This looks very cool! 

So if I understand things correctly, the helper will replace (possibly nested) attrsets containing a `_secret` attribute with a placeholder string/some-other-format-specific-bit-of-syntax. The helper then generates a script one can call at the beginning of the respective systemd service for replacing the placeholders.

A few dumb questions (I skimmed the code, so I'm sure they'd be answerable is I paid more attention):

- do the secrets remain substituted in place until the next activation? If yes, I guess the replacement script will just do nothing new on subsequent runs?
- does the file where the replacement happens need to exist beforehand, or is it simply created by the replacement script?
- if I remove service `foo` from my config, will the configuration containing the secrets remain on disk? (assuming I wasn't using an impermanence-based setup) If yes, would it be feasible to store all such "configs with secrets substituted-in" in a separate directory and simply symlink them in the correct place? (or would that run into permission issues?)
